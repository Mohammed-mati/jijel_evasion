import 'package:flutter/material.dart';
import '../models/beach.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import 'beach_details_page.dart';

class BeachesPage extends StatelessWidget {
  const BeachesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Les plages de Jijel',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                '3 idées pour votre prochaine escapade.',
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.textSecondary,
                ),
              ),

              const SizedBox(height: 20),

              ...beaches.map(
                (beach) => Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: beachCard(context, beach),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget beachCard(BuildContext context, Beach beach) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),
            child: Stack(
              children: [
                Image.asset(
                  beach.image,
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  top: 10,
                  right: 10,
                  child: ValueListenableBuilder<List<String>>(
                    valueListenable: FavoritesService.favorites,
                    builder: (context, favorites, child) {
                      final isFavorite =
                          FavoritesService.isFavorite(beach);

                      return IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.secondary,
                        ),
                        onPressed: () {
                          FavoritesService.toggleFavorite(beach);
                        },
                        icon: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                        ),
                      );
                    },
                  ),
                ),

                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Visuel d’ambiance',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        beach.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        beach.subtitle,
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.lightTurquoise,
                    foregroundColor: AppTheme.secondary,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            BeachDetailsPage(beach: beach),
                      ),
                    );
                  },
                  icon: const Icon(Icons.arrow_outward),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}