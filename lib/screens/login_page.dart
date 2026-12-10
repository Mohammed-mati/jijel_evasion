import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../services/auth_service.dart';
import 'register_page.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _authService = AuthService();

  bool masquerPassword = true;
  bool chargement = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // INITIALISATION DES ANIMATIONS

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _animationController.dispose();

    super.dispose();
  }

  // CONNEXION

  Future<void> connexion() async {
    if (chargement) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      chargement = true;
    });

    try {
      final resultat = await _authService.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;

      if (resultat) {
        Navigator.pushAndRemoveUntil(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 650),

            pageBuilder: (context, animation, secondaryAnimation) {
              return const HomePage();
            },

            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          ),
          (route) => false,
        );
      } else {
        afficherErreur('Adresse e-mail ou mot de passe incorrect.');
      }
    } catch (e) {
      if (!mounted) return;

      afficherErreur('Une erreur est survenue. Veuillez réessayer.');
    } finally {
      if (mounted) {
        setState(() {
          chargement = false;
        });
      }
    }
  }

  // MESSAGE D'ERREUR

  void afficherErreur(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppTheme.danger,
        behavior: SnackBarBehavior.floating,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),

        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),

            const SizedBox(width: 12),

            Expanded(
              child: Text(message, style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  // DECORATION DES CHAMPS

  InputDecoration decoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,

      hintStyle: const TextStyle(color: Colors.white54, fontSize: 14),

      prefixIcon: Icon(icon, color: AppTheme.turquoise),

      filled: true,

      fillColor: Colors.white.withValues(alpha: 0.09),

      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),

        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.18)),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),

        borderSide: const BorderSide(color: AppTheme.turquoise, width: 2),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),

        borderSide: const BorderSide(color: AppTheme.danger),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),

        borderSide: const BorderSide(color: AppTheme.danger, width: 2),
      ),

      errorStyle: const TextStyle(color: Color(0xFFFFB4B4)),
    );
  }

  // LOGO PREMIUM

  Widget construireLogo() {
    return Container(
      width: 90,
      height: 90,

      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppTheme.turquoiseGradient,

        border: Border.all(
          color: Colors.white.withValues(alpha: 0.45),
          width: 2,
        ),

        boxShadow: [
          BoxShadow(
            color: AppTheme.turquoise.withValues(alpha: 0.45),
            blurRadius: 35,
            spreadRadius: 3,
          ),
        ],
      ),

      child: const Icon(Icons.anchor_rounded, color: Colors.white, size: 48),
    );
  }

  // BOUTON DE CONNEXION

  Widget construireBouton() {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        gradient: AppTheme.turquoiseGradient,
        borderRadius: BorderRadius.circular(18),
        boxShadow: AppTheme.turquoiseShadow,
      ),

      child: ElevatedButton(
        onPressed: chargement ? null : connexion,

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.transparent,
          disabledForegroundColor: Colors.white70,
          shadowColor: Colors.transparent,
          elevation: 0,

          minimumSize: const Size(double.infinity, 58),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),

          child: chargement
              ? const SizedBox(
                  key: ValueKey('loading'),
                  width: 24,
                  height: 24,

                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
              : const Row(
                  key: ValueKey('login'),

                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      'Se connecter',

                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(width: 12),

                    Icon(Icons.arrow_forward_rounded),
                  ],
                ),
        ),
      ),
    );
  }

  // FORMULAIRE PREMIUM

  Widget construireFormulaire() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),

      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),

        child: Container(
          padding: const EdgeInsets.all(26),

          decoration: BoxDecoration(
            color: AppTheme.ocean.withValues(alpha: 0.72),

            borderRadius: BorderRadius.circular(30),

            border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  'Bienvenue !',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Connectez-vous pour continuer votre aventure.',

                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 30),

                // ADRESSE EMAIL
                const Text(
                  'Adresse e-mail',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: _emailController,
                  enabled: !chargement,

                  keyboardType: TextInputType.emailAddress,

                  textInputAction: TextInputAction.next,

                  autofillHints: const [AutofillHints.email],

                  style: const TextStyle(color: Colors.white),

                  cursorColor: AppTheme.turquoise,

                  decoration: decoration(
                    'votre@email.com',
                    Icons.email_outlined,
                  ),

                  validator: (value) {
                    final email = value?.trim() ?? '';

                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(email)) {
                      return 'Entrez un e-mail valide.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 24),

                // MOT DE PASSE
                const Text(
                  'Mot de passe',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: _passwordController,
                  enabled: !chargement,
                  obscureText: masquerPassword,

                  textInputAction: TextInputAction.done,

                  autofillHints: const [AutofillHints.password],

                  style: const TextStyle(color: Colors.white),

                  cursorColor: AppTheme.turquoise,

                  onFieldSubmitted: (_) {
                    connexion();
                  },

                  decoration:
                      decoration(
                        'Votre mot de passe',
                        Icons.lock_outline_rounded,
                      ).copyWith(
                        suffixIcon: IconButton(
                          tooltip: masquerPassword
                              ? 'Afficher le mot de passe'
                              : 'Masquer le mot de passe',

                          onPressed: () {
                            setState(() {
                              masquerPassword = !masquerPassword;
                            });
                          },

                          icon: Icon(
                            masquerPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,

                            color: Colors.white60,
                          ),
                        ),
                      ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Entrez votre mot de passe.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 18),

                // INFORMATION
                const Row(
                  children: [
                    Icon(
                      Icons.lock_outline,
                      color: AppTheme.turquoise,
                      size: 17,
                    ),

                    SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        'Connexion à votre compte local',

                        style: TextStyle(color: Colors.white60, fontSize: 12),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 26),

                construireBouton(),

                const SizedBox(height: 24),

                // SEPARATEUR
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.white.withValues(alpha: 0.20),
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),

                      child: Text(
                        'NOUVEAU VOYAGEUR',

                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 10,
                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    Expanded(
                      child: Divider(
                        color: Colors.white.withValues(alpha: 0.20),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // INSCRIPTION
                SizedBox(
                  width: double.infinity,

                  child: OutlinedButton.icon(
                    onPressed: chargement
                        ? null
                        : () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (context) => const RegisterPage(),
                              ),
                            );
                          },

                    icon: const Icon(Icons.person_add_alt_1_rounded),

                    label: const Text('Créer un compte'),

                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,

                      minimumSize: const Size(double.infinity, 54),

                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.35),
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // INTERFACE PRINCIPALE

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.ocean,

      body: Stack(
        fit: StackFit.expand,

        children: [
          // IMAGE IMMERSIVE

          Image.asset(
            'assets/images/jijel.jpg',
            fit: BoxFit.cover,

            errorBuilder: (context, error, stackTrace) {
              return const DecoratedBox(
                decoration: BoxDecoration(gradient: AppTheme.premiumGradient),
              );
            },
          ),

          // DEGRADE
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,

                colors: [
                  AppTheme.ocean.withValues(alpha: 0.30),

                  AppTheme.ocean.withValues(alpha: 0.65),

                  AppTheme.ocean.withValues(alpha: 0.98),
                ],
              ),
            ),
          ),

          // LUMIERE TURQUOISE
          Positioned(
            top: -100,
            right: -100,

            child: Container(
              width: 280,
              height: 280,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                boxShadow: [
                  BoxShadow(
                    color: AppTheme.turquoise.withValues(alpha: 0.20),

                    blurRadius: 100,
                    spreadRadius: 25,
                  ),
                ],
              ),
            ),
          ),

          // CONTENU
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 30,
                    ),

                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),

                      child: FadeTransition(
                        opacity: _fadeAnimation,

                        child: SlideTransition(
                          position: _slideAnimation,

                          child: AutofillGroup(
                            child: Column(
                              children: [
                                construireLogo(),

                                const SizedBox(height: 20),

                                const Text(
                                  'JIJEL',

                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 44,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 7,
                                  ),
                                ),

                                const Text(
                                  'É V A S I O N',

                                  style: TextStyle(
                                    color: AppTheme.gold,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 4,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                const Text(
                                  'La Méditerranée autrement',

                                  textAlign: TextAlign.center,

                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 15,
                                    letterSpacing: 0.5,
                                  ),
                                ),

                                const SizedBox(height: 32),

                                construireFormulaire(),

                                const SizedBox(height: 30),

                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,

                                  children: [
                                    Icon(
                                      Icons.location_on_outlined,
                                      color: AppTheme.gold,
                                      size: 17,
                                    ),

                                    SizedBox(width: 6),

                                    Text(
                                      'Jijel • Algérie',

                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                const Text(
                                  'EXPLOREZ • DÉCOUVREZ • ÉVADEZ-VOUS',

                                  textAlign: TextAlign.center,

                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 9,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
