import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../models/user_profile.dart';
import '../services/profile_service.dart';
import '../services/favorites_service.dart';
import '../services/escapade_service.dart';
import '../services/auth_service.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();

  final _service = ProfileService();
  final _authService = AuthService();

  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final _telephoneController = TextEditingController();

  bool chargement = true;
  bool enregistrement = false;
  bool deconnexion = false;
  bool erreur = false;

  int nombreFavoris = 0;
  int nombreEscapades = 0;

  @override
  void initState() {
    super.initState();
    chargerProfil();
  }

  Future<void> chargerProfil() async {
    try {
      final profil = await _service.getProfile();
      final compte = await _authService.getAccount();

      final escapades =
          await EscapadeService().getEscapades();

      if (!mounted) return;

      setState(() {
        _nomController.text = profil.nom;
        _prenomController.text = profil.prenom;
        _emailController.text = compte?.email ?? profil.email;
        _telephoneController.text = profil.telephone;

        nombreFavoris =
            FavoritesService.favorites.value.length;

        nombreEscapades = escapades.length;

        chargement = false;
        erreur = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        chargement = false;
        erreur = true;
      });
    }
  }

  Future<void> enregistrerProfil() async {
    if (enregistrement || deconnexion) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      enregistrement = true;
    });

    final profil = UserProfile(
      nom: _nomController.text.trim(),
      prenom: _prenomController.text.trim(),
      email: _emailController.text.trim(),
      telephone: _telephoneController.text.trim(),
    );

    try {
      await _service.saveProfile(profil);

      if (!mounted) return;

      setState(() {
        enregistrement = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: AppTheme.secondary,
          content: Text(
            'Profil enregistré avec succès !',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        enregistrement = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Erreur lors de l'enregistrement.",
          ),
        ),
      );
    }
  }

  // DECONNEXION UTILISATEUR

  Future<void> seDeconnecter() async {
    if (deconnexion || enregistrement) return;

    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          icon: const Icon(
            Icons.logout,
            color: Colors.red,
            size: 40,
          ),

          title: const Text(
            'Déconnexion',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: const Text(
            'Voulez-vous vraiment vous déconnecter '
            'de Jijel Évasion ?',
            textAlign: TextAlign.center,
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Annuler'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              child: const Text('Se déconnecter'),
            ),
          ],
        );
      },
    );

    if (confirmation != true || !mounted) return;

    setState(() {
      deconnexion = true;
    });

    try {
      await _authService.logout();

      if (await _authService.isLoggedIn()) {
        throw Exception('La session est toujours active.');
      }

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        deconnexion = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Erreur lors de la déconnexion.',
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _telephoneController.dispose();

    super.dispose();
  }

  InputDecoration decoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(
        icon,
        color: AppTheme.secondary,
      ),
      filled: true,
      fillColor: AppTheme.background,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget statistique(
    IconData icon,
    String titre,
    int nombre,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          children: [
            Icon(
              icon,
              color: AppTheme.secondary,
              size: 30,
            ),

            const SizedBox(height: 10),

            Text(
              '$nombre',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              titre,
              style: const TextStyle(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nomComplet =
        '${_prenomController.text} ${_nomController.text}'
            .trim();

    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(
        backgroundColor: AppTheme.background,
        foregroundColor: AppTheme.primary,
        title: const Text('Mon profil'),
      ),

      body: chargement
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : erreur
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: chargerProfil,
                        child: const Text('Réessayer'),
                      ),
                      TextButton(
                        onPressed: deconnexion
                            ? null
                            : seDeconnecter,
                        child: const Text('Se déconnecter'),
                      ),
                    ],
                  ),
                )
              : Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),

                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 500,
                      ),

                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(30),

                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(25),

                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppTheme.primary,
                                  AppTheme.secondary,
                                ],
                              ),
                            ),

                            child: Column(
                              children: [
                                const CircleAvatar(
                                  radius: 45,
                                  backgroundColor: Colors.white,

                                  child: Icon(
                                    Icons.person_outline,
                                    size: 50,
                                    color: AppTheme.primary,
                                  ),
                                ),

                                const SizedBox(height: 15),

                                Text(
                                  nomComplet.isEmpty
                                      ? 'Bienvenue, voyageur !'
                                      : nomComplet,

                                  textAlign: TextAlign.center,

                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                const Text(
                                  'Explorateur de Jijel',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          Row(
                            children: [
                              statistique(
                                Icons.favorite_border,
                                'Favoris',
                                nombreFavoris,
                              ),

                              const SizedBox(width: 15),

                              statistique(
                                Icons.calendar_month_outlined,
                                'Escapades',
                                nombreEscapades,
                              ),
                            ],
                          ),

                          const SizedBox(height: 25),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(25),
                            ),

                            child: Form(
                              key: _formKey,

                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.stretch,

                                children: [
                                  const Text(
                                    'Informations personnelles',

                                    style: TextStyle(
                                      fontSize: 21,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.primary,
                                    ),
                                  ),

                                  const SizedBox(height: 25),

                                  TextFormField(
                                    controller: _prenomController,

                                    decoration: decoration(
                                      'Prénom',
                                      Icons.person_outline,
                                    ),

                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Entrez votre prénom.';
                                      }

                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 18),

                                  TextFormField(
                                    controller: _nomController,

                                    decoration: decoration(
                                      'Nom',
                                      Icons.badge_outlined,
                                    ),

                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Entrez votre nom.';
                                      }

                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 18),

                                  TextFormField(
                                    controller: _emailController,

                                    readOnly: true,

                                    decoration: decoration(
                                      'Adresse courriel',
                                      Icons.email_outlined,
                                    ).copyWith(
                                      suffixIcon: const Icon(
                                        Icons.lock_outline,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  const Text(
                                    'Le courriel est associé à votre compte.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textSecondary,
                                    ),
                                  ),

                                  const SizedBox(height: 18),

                                  TextFormField(
                                    controller: _telephoneController,

                                    keyboardType: TextInputType.phone,

                                    decoration: decoration(
                                      'Téléphone',
                                      Icons.phone_outlined,
                                    ),
                                  ),

                                  const SizedBox(height: 25),

                                  SizedBox(
                                    height: 55,

                                    child: ElevatedButton.icon(
                                      onPressed:
                                          enregistrement || deconnexion
                                              ? null
                                              : enregistrerProfil,

                                      icon: const Icon(
                                        Icons.save_outlined,
                                      ),

                                      label: Text(
                                        enregistrement
                                            ? 'Enregistrement...'
                                            : 'Enregistrer mon profil',
                                      ),

                                      style:
                                          ElevatedButton.styleFrom(
                                        backgroundColor:
                                            AppTheme.primary,

                                        foregroundColor:
                                            Colors.white,

                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),

                          // SECTION DECONNEXION

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(25),
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.stretch,

                              children: [
                                const Text(
                                  'Gestion du compte',

                                  style: TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.primary,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                const Text(
                                  'Vous pouvez fermer votre session '
                                  'à tout moment.',

                                  style: TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontSize: 14,
                                  ),
                                ),

                                const SizedBox(height: 20),

                                SizedBox(
                                  height: 55,

                                  child: OutlinedButton.icon(
                                    onPressed:
                                        deconnexion || enregistrement
                                            ? null
                                            : seDeconnecter,

                                    icon: const Icon(
                                      Icons.logout,
                                    ),

                                    label: Text(
                                      deconnexion
                                          ? 'Déconnexion...'
                                          : 'Se déconnecter',

                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.red,

                                      backgroundColor:
                                          const Color(0xFFFFF1F2),

                                      side: const BorderSide(
                                        color: Colors.red,
                                      ),

                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(15),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 25),

                          const Text(
                            'Jijel Évasion • Version 1.0.0',

                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 13,
                            ),
                          ),

                          const SizedBox(height: 15),
                        ],
                      ),
                    ),
                  ),
                ),
    );
  }
}