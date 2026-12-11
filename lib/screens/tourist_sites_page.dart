import 'package:flutter/material.dart';

import '../models/tourist_site.dart';
import '../theme/app_theme.dart';
import 'tourist_site_details_page.dart';

class TouristSitesPage extends StatefulWidget {
  const TouristSitesPage({super.key});

  @override
  State<TouristSitesPage> createState() => _TouristSitesPageState();
}

class _TouristSitesPageState extends State<TouristSitesPage> {
  String categorie = 'Tous';
  String recherche = '';

  final categories = [
    'Tous',
    'Nature',
    'Parc naturel',
    'Patrimoine',
    'Panorama',
    'Découverte',
  ];

  List<TouristSite> get sitesFiltres {
    return touristSites.where((site) {
      final texte = '${site.name} ${site.location} ${site.description}'
          .toLowerCase();

      return texte.contains(recherche.toLowerCase().trim()) &&
          (categorie == 'Tous' || site.category == categorie);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sites touristiques'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),

                  decoration: BoxDecoration(
                    gradient: AppTheme.premiumGradient,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: AppTheme.premiumShadow,
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Icon(
                        Icons.landscape_rounded,
                        size: 55,
                        color: AppTheme.gold,
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Découvrez les trésors de Jijel',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'Nature, patrimoine et paysages exceptionnels.',

                        style: TextStyle(color: Colors.white70, fontSize: 17),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        '${touristSites.length} sites à découvrir',

                        style: const TextStyle(
                          color: AppTheme.gold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                TextField(
                  onChanged: (valeur) {
                    setState(() {
                      recherche = valeur;
                    });
                  },

                  decoration: const InputDecoration(
                    hintText: 'Rechercher un site touristique...',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppTheme.turquoise,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,

                  children: categories.map((element) {
                    final actif = categorie == element;

                    return ChoiceChip(
                      label: Text(element),
                      selected: actif,

                      selectedColor: AppTheme.turquoise.withValues(alpha: 0.25),

                      onSelected: (_) {
                        setState(() {
                          categorie = element;
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 25),

                Text(
                  '${sitesFiltres.length} sites touristiques',

                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                if (sitesFiltres.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),

                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 65,
                            color: AppTheme.turquoise,
                          ),

                          SizedBox(height: 15),

                          Text('Aucun site trouvé'),
                        ],
                      ),
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      int colonnes = 1;

                      if (constraints.maxWidth >= 1000) {
                        colonnes = 3;
                      } else if (constraints.maxWidth >= 600) {
                        colonnes = 2;
                      }

                      final largeur =
                          (constraints.maxWidth - (colonnes - 1) * 20) /
                          colonnes;

                      return Wrap(
                        spacing: 20,
                        runSpacing: 20,

                        children: sitesFiltres.map((site) {
                          return SizedBox(
                            width: largeur,
                            child: carteSite(site),
                          );
                        }).toList(),
                      );
                    },
                  ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget carteSite(TouristSite site) {
    final colors = Theme.of(context).colorScheme;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 500),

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
              height: 240,
              width: double.infinity,

              child: Stack(
                fit: StackFit.expand,

                children: [
                  Hero(
                    tag: 'tourist-${site.name}',

                    child: Image.asset(
                      site.image,
                      fit: BoxFit.cover,

                      errorBuilder: (_, error, stackTrace) {
                        return Container(
                          decoration: const BoxDecoration(
                            gradient: AppTheme.premiumGradient,
                          ),

                          child: const Center(
                            child: Icon(
                              Icons.landscape_rounded,
                              color: Colors.white70,
                              size: 75,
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
                        horizontal: 13,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: AppTheme.gold,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        site.category,

                        style: const TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 20,
                    left: 18,
                    right: 18,

                    child: Text(
                      site.name,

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
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        color: AppTheme.turquoise,
                        size: 20,
                      ),

                      const SizedBox(width: 6),

                      Expanded(
                        child: Text(
                          site.location,

                          style: const TextStyle(
                            color: AppTheme.turquoise,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Text(
                    site.description,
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
                      icon: const Icon(Icons.explore_rounded),
                      label: const Text('Découvrir le site'),

                      onPressed: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) => TouristSiteDetailsPage(site: site),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.secondary,
                        foregroundColor: Colors.white,

                        padding: const EdgeInsets.symmetric(vertical: 16),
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
}
