import 'package:flutter/material.dart';

import '../models/tourist_site.dart';
import '../theme/app_theme.dart';

class TouristSiteDetailsPage extends StatelessWidget {
  final TouristSite site;

  const TouristSiteDetailsPage({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(site.name), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),

                  child: Hero(
                    tag: 'tourist-${site.name}',

                    child: Image.asset(
                      site.image,
                      width: double.infinity,
                      height: 350,
                      fit: BoxFit.cover,

                      errorBuilder: (_, error, stackTrace) {
                        return Container(
                          height: 350,
                          width: double.infinity,

                          decoration: const BoxDecoration(
                            gradient: AppTheme.premiumGradient,
                          ),

                          child: const Center(
                            child: Icon(
                              Icons.landscape_rounded,
                              color: Colors.white,
                              size: 100,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Text(
                  site.name,

                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Wrap(
                  spacing: 12,
                  runSpacing: 10,

                  children: [
                    Chip(
                      avatar: const Icon(
                        Icons.location_on_rounded,
                        color: AppTheme.turquoise,
                      ),

                      label: Text(site.location),
                    ),

                    Chip(
                      avatar: const Icon(
                        Icons.category_rounded,
                        color: AppTheme.turquoise,
                      ),

                      label: Text(site.category),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                section(
                  context,
                  'À propos du site',
                  Icons.info_outline_rounded,

                  Text(
                    site.description,

                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      fontSize: 17,
                      height: 1.7,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                section(
                  context,
                  'Activités suggérées',
                  Icons.explore_rounded,

                  Column(
                    children: site.activities.map((activite) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,

                        leading: const Icon(
                          Icons.check_circle_rounded,
                          color: AppTheme.turquoise,
                        ),

                        title: Text(activite),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    gradient: AppTheme.premiumGradient,
                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Icon(Icons.eco_rounded, color: AppTheme.gold, size: 40),

                      SizedBox(height: 15),

                      Text(
                        'Tourisme responsable',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        'Respectez la nature, préservez les lieux '
                        'touristiques et vérifiez les conditions '
                        'd’accès avant votre visite.',

                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),

                    icon: const Icon(Icons.arrow_back_rounded),

                    label: const Text('Retour aux sites'),

                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(18),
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

  Widget section(
    BuildContext context,
    String titre,
    IconData icon,
    Widget contenu,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(25),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.turquoise, size: 30),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  titre,

                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          contenu,
        ],
      ),
    );
  }
}
