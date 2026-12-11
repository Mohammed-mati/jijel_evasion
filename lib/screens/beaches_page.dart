import 'package:flutter/material.dart';

import '../models/beach.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import 'beach_details_page.dart';

class BeachesPage extends StatefulWidget {
  const BeachesPage({super.key});

  @override
  State<BeachesPage> createState() => _BeachesPageState();
}

class _BeachesPageState extends State<BeachesPage> {
  final TextEditingController rechercheController = TextEditingController();

  String recherche = '';
  String categorie = 'Toutes';
  String tri = 'Par défaut';

  final List<String> categories = [
    'Toutes',
    'Centre',
    'Est',
    'Ouest',
    'Favoris',
  ];

  final Map<String, String> secteurs = {
    'Plage Rouge': 'Ouest',
    'Kotama': 'Centre',
    'Les Aftis': 'Ouest',
    'Grand Phare': 'Centre',
    'La Crique': 'Centre',
    'Beni Belaïd': 'Est',
    'El Kennar': 'Est',
    'Tassoust': 'Est',
    'Bazoul': 'Est',
    'Sidi Abdelaziz': 'Est',
    "Oued Z'hor": 'Est',
    'Ziama Mansouriah': 'Ouest',
    'El Aouana': 'Ouest',
    'Ouled Bounar': 'Centre',
    'Rocher Noir': 'Ouest',
  };

  @override
  void dispose() {
    rechercheController.dispose();
    super.dispose();
  }

  String normaliser(String texte) {
    return texte
        .toLowerCase()
        .replaceAll(RegExp('[éèêë]'), 'e')
        .replaceAll(RegExp('[àâä]'), 'a')
        .replaceAll(RegExp('[îï]'), 'i')
        .replaceAll(RegExp('[ôö]'), 'o')
        .replaceAll(RegExp('[ùûü]'), 'u')
        .replaceAll('ç', 'c');
  }

  List<Beach> filtrerPlages() {
    final mot = normaliser(recherche.trim());

    final resultat = beaches.where((plage) {
      final texte = normaliser(
        '${plage.name} ${plage.subtitle} ${plage.description}',
      );

      final correspondRecherche = texte.contains(mot);

      bool correspondCategorie = true;

      if (categorie == 'Favoris') {
        correspondCategorie = FavoritesService.isFavorite(plage);
      } else if (categorie != 'Toutes') {
        correspondCategorie = secteurs[plage.name] == categorie;
      }

      return correspondRecherche && correspondCategorie;
    }).toList();

    if (tri == 'A - Z') {
      resultat.sort((a, b) => normaliser(a.name).compareTo(normaliser(b.name)));
    }

    if (tri == 'Z - A') {
      resultat.sort((a, b) => normaliser(b.name).compareTo(normaliser(a.name)));
    }

    return resultat;
  }

  void reinitialiser() {
    rechercheController.clear();

    setState(() {
      recherche = '';
      categorie = 'Toutes';
      tri = 'Par défaut';
    });
  }

  void ouvrirDetails(Beach plage) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BeachDetailsPage(beach: plage)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: FavoritesService.favorites,

      builder: (context, favoris, child) {
        final plages = filtrerPlages();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(22),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1500),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  entetePremium(),

                  const SizedBox(height: 25),

                  barreRecherche(),

                  const SizedBox(height: 20),

                  filtresCategories(),

                  const SizedBox(height: 25),

                  barreResultats(plages.length),

                  const SizedBox(height: 20),

                  if (plages.isEmpty) aucunResultat() else grillePlages(plages),

                  const SizedBox(height: 35),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget entetePremium() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 260),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: AppTheme.premiumShadow,
      ),

      clipBehavior: Clip.antiAlias,

      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/jijel.jpg',
              fit: BoxFit.cover,

              errorBuilder: (_, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: AppTheme.premiumGradient,
                  ),
                );
              },
            ),
          ),

          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xEE0B1F3A), Color(0x88008F83)],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(30),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: AppTheme.gold,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: const Text(
                    'DESTINATIONS PREMIUM',
                    style: TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Explorez les plages de Jijel',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Découvrez le littoral méditerranéen et trouvez votre prochaine destination.',

                  style: TextStyle(color: Colors.white70, fontSize: 17),
                ),

                const SizedBox(height: 20),

                Text(
                  '${beaches.length} destinations à découvrir',

                  style: const TextStyle(
                    color: AppTheme.gold,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget barreRecherche() {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: TextField(
        controller: rechercheController,

        onChanged: (valeur) {
          setState(() {
            recherche = valeur;
          });
        },

        decoration: InputDecoration(
          hintText: 'Rechercher une plage...',

          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppTheme.turquoise,
            size: 28,
          ),

          suffixIcon: recherche.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close_rounded),

                  onPressed: () {
                    rechercheController.clear();

                    setState(() {
                      recherche = '';
                    });
                  },
                )
              : null,

          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 22,
          ),
        ),
      ),
    );
  }

  IconData iconeCategorie(String valeur) {
    switch (valeur) {
      case 'Centre':
        return Icons.location_city_rounded;

      case 'Est':
        return Icons.east_rounded;

      case 'Ouest':
        return Icons.west_rounded;

      case 'Favoris':
        return Icons.favorite_rounded;

      default:
        return Icons.beach_access_rounded;
    }
  }

  Widget filtresCategories() {
    final colors = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 12,
      runSpacing: 12,

      children: categories.map((element) {
        final actif = categorie == element;

        return InkWell(
          borderRadius: BorderRadius.circular(25),

          onTap: () {
            setState(() {
              categorie = element;
            });
          },

          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),

            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),

            decoration: BoxDecoration(
              gradient: actif ? AppTheme.turquoiseGradient : null,

              color: actif ? null : colors.surface,

              borderRadius: BorderRadius.circular(25),

              border: Border.all(
                color: actif ? AppTheme.turquoise : colors.outlineVariant,
              ),
            ),

            child: Row(
              mainAxisSize: MainAxisSize.min,

              children: [
                Icon(
                  iconeCategorie(element),

                  color: actif ? Colors.white : AppTheme.turquoise,

                  size: 20,
                ),

                const SizedBox(width: 8),

                Text(
                  element,

                  style: TextStyle(
                    color: actif ? Colors.white : colors.onSurface,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget barreResultats(int nombre) {
    return Wrap(
      spacing: 20,
      runSpacing: 12,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,

      children: [
        Text(
          '$nombre destination${nombre > 1 ? 's' : ''}',

          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),

        Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            const Icon(Icons.sort_rounded, color: AppTheme.turquoise),

            const SizedBox(width: 8),

            DropdownButton<String>(
              value: tri,

              items: ['Par défaut', 'A - Z', 'Z - A'].map((element) {
                return DropdownMenuItem(value: element, child: Text(element));
              }).toList(),

              onChanged: (valeur) {
                if (valeur == null) return;

                setState(() {
                  tri = valeur;
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget grillePlages(List<Beach> plages) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int colonnes = 1;

        if (constraints.maxWidth >= 1150) {
          colonnes = 4;
        } else if (constraints.maxWidth >= 850) {
          colonnes = 3;
        } else if (constraints.maxWidth >= 550) {
          colonnes = 2;
        }

        const espace = 18.0;

        final largeur =
            (constraints.maxWidth - espace * (colonnes - 1)) / colonnes;

        return Wrap(
          spacing: espace,
          runSpacing: espace,

          children: plages.map((plage) {
            return SizedBox(
              key: ValueKey(plage.name),
              width: largeur,
              child: cartePlage(plage),
            );
          }).toList(),
        );
      },
    );
  }

  Widget cartePlage(Beach plage) {
    final colors = Theme.of(context).colorScheme;
    final favori = FavoritesService.isFavorite(plage);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),

      builder: (context, valeur, child) {
        return Opacity(
          opacity: valeur,

          child: Transform.translate(
            offset: Offset(0, 20 * (1 - valeur)),
            child: child,
          ),
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(25),

          border: Border.all(color: colors.outlineVariant),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        clipBehavior: Clip.antiAlias,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            SizedBox(
              height: 230,
              width: double.infinity,

              child: Stack(
                fit: StackFit.expand,

                children: [
                  Hero(
                    tag: 'beach-${plage.name}',

                    child: Image.asset(
                      plage.image,
                      fit: BoxFit.cover,

                      errorBuilder: (_, error, stackTrace) {
                        return Container(
                          color: AppTheme.primary,

                          child: const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              color: Colors.white70,
                              size: 50,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,

                        colors: [Colors.transparent, Colors.black87],
                      ),
                    ),
                  ),

                  Positioned(
                    top: 15,
                    left: 15,

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.85),

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        secteurs[plage.name] ?? 'Jijel',

                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 12,
                    right: 12,

                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),

                      child: IconButton(
                        tooltip: favori
                            ? 'Retirer des favoris'
                            : 'Ajouter aux favoris',

                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          try {
                            await FavoritesService.toggleFavorite(plage);
                          } catch (_) {
                            if (!mounted) return;

                            messenger.showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Impossible de sauvegarder le favori.',
                                ),
                              ),
                            );
                          }
                        },

                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),

                          child: Icon(
                            favori
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,

                            key: ValueKey(favori),

                            color: favori ? Colors.red : AppTheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 18,

                    child: Text(
                      plage.name,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    plage.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      color: AppTheme.turquoise,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    plage.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,

                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      onPressed: () => ouvrirDetails(plage),

                      icon: const Icon(Icons.explore_rounded),

                      label: const Text('Découvrir la plage'),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.secondary,
                        foregroundColor: Colors.white,

                        padding: const EdgeInsets.symmetric(vertical: 15),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget aucunResultat() {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(25),
      ),

      child: Column(
        children: [
          const Icon(
            Icons.search_off_rounded,
            size: 80,
            color: AppTheme.turquoise,
          ),

          const SizedBox(height: 20),

          Text(
            'Aucune destination trouvée',

            style: TextStyle(
              color: colors.onSurface,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Essayez une autre recherche ou modifiez les filtres.',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 25),

          ElevatedButton.icon(
            onPressed: reinitialiser,

            icon: const Icon(Icons.refresh_rounded),

            label: const Text('Réinitialiser les filtres'),
          ),
        ],
      ),
    );
  }
}
