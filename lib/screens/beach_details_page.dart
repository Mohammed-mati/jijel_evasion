import 'package:flutter/material.dart';

import '../models/beach.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';

class BeachDetailsPage extends StatelessWidget {
  final Beach beach;

  const BeachDetailsPage({super.key, required this.beach});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(
        title: Text(beach.name),
        backgroundColor: AppTheme.background,
        foregroundColor: AppTheme.primary,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),

                  child: Stack(
                    children: [
                      Hero(
                        tag: 'beach-${beach.name}',

                        child: Image.asset(
                          beach.image,
                          width: double.infinity,
                          height: 320,
                          fit: BoxFit.cover,
                        ),
                      ),

                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,

                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.75),
                              ],
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 25,
                        left: 25,
                        right: 25,

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  color: Colors.white,
                                  size: 18,
                                ),

                                SizedBox(width: 6),

                                Text(
                                  'Jijel, Algérie',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            Text(
                              beach.name,

                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 5),

                            const Text(
                              'Visuel d’ambiance',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                Row(
                  children: [
                    infoCard(Icons.waves, 'Littoral', 'Méditerranée'),

                    const SizedBox(width: 12),

                    infoCard(
                      Icons.location_on_outlined,
                      'Destination',
                      'Jijel',
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        'À propos de cette plage',

                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        beach.subtitle,

                        style: const TextStyle(
                          color: AppTheme.secondary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        beach.description,

                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 16,
                          height: 1.7,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    color: AppTheme.lightTurquoise,
                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.lightbulb_outline,
                            color: AppTheme.secondary,
                            size: 28,
                          ),

                          SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              'Conseils de voyage',

                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 16),

                      Text(
                        '• Vérifiez la météo avant votre départ.\n'
                        '• Prévoyez de l’eau et une protection solaire.\n'
                        '• Respectez la nature et la propreté des plages.\n'
                        '• Respectez les consignes de baignade.',

                        style: TextStyle(
                          fontSize: 14,
                          height: 1.8,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                ValueListenableBuilder<List<String>>(
                  valueListenable: FavoritesService.favorites,

                  builder: (context, favorites, child) {
                    final isFavorite = FavoritesService.isFavorite(beach);

                    return SizedBox(
                      width: double.infinity,
                      height: 58,

                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFavorite
                              ? AppTheme.danger
                              : AppTheme.primary,

                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () {
                          FavoritesService.toggleFavorite(beach);
                        },

                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),

                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,

                            key: ValueKey(isFavorite),
                          ),
                        ),

                        label: Text(
                          isFavorite
                              ? 'Retirer des favoris'
                              : 'Ajouter aux favoris',

                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget infoCard(IconData icon, String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),

        child: Column(
          children: [
            Icon(icon, color: AppTheme.secondary, size: 30),

            const SizedBox(height: 10),

            Text(
              title,

              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              value,
              textAlign: TextAlign.center,

              style: const TextStyle(
                color: AppTheme.primary,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
