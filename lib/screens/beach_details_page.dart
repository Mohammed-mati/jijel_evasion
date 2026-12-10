import 'package:flutter/material.dart';
import '../models/beach.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';

class BeachDetailsPage extends StatelessWidget {
  final Beach beach;

  const BeachDetailsPage({
    super.key,
    required this.beach,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(
        backgroundColor: AppTheme.background,
        foregroundColor: AppTheme.primary,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Détails de la plage',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Jijel Évasion',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    beach.image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        beach.name,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.lightTurquoise,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Mer & nature',
                        style: TextStyle(
                          color: AppTheme.secondary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                const Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: AppTheme.secondary,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Région de Jijel, Algérie',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Text(
                  beach.description,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: AppTheme.textSecondary,
                  ),
                ),

                const SizedBox(height: 24),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Pour une visite sereine',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      conseil(
                        Icons.wb_sunny_outlined,
                        'Prévoyez de l’eau et une protection solaire.',
                      ),

                      const SizedBox(height: 12),

                      conseil(
                        Icons.waves,
                        'Vérifiez les conditions de mer '
                        'avant de vous baigner.',
                      ),

                      const SizedBox(height: 12),

                      conseil(
                        Icons.eco_outlined,
                        'Emportez vos déchets et préservez le littoral.',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                ValueListenableBuilder<List<String>>(
                  valueListenable: FavoritesService.favorites,
                  builder: (context, favorites, child) {
                    final isFavorite =
                        FavoritesService.isFavorite(beach);

                    return SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFavorite
                              ? AppTheme.secondary
                              : AppTheme.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        onPressed: () async {
                          await FavoritesService.toggleFavorite(beach);

                          if (!context.mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isFavorite
                                    ? '${beach.name} retirée des favoris'
                                    : '${beach.name} ajoutée aux favoris',
                              ),
                            ),
                          );
                        },

                        icon: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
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

                const SizedBox(height: 12),

                const Center(
                  child: Text(
                    'Gardez cette idée pour votre prochaine escapade.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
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

  Widget conseil(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppTheme.secondary,
          size: 24,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}