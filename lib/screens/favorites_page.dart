import 'package:flutter/material.dart';
import '../models/beach.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import 'beach_details_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: FavoritesService.favorites,
      builder: (context, favorites, child) {
        final favoriteBeaches = beaches
            .where((beach) => favorites.contains(beach.name))
            .toList();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Mes favoris',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '${favoriteBeaches.length} plage(s) enregistrée(s), '
                    'mille envies d’évasion.',
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 24),

                  if (favoriteBeaches.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(40),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 65,
                            color: AppTheme.secondary,
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Aucun favori',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Explorez les plages pour ajouter '
                            'vos coups de cœur.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),

                  ...favoriteBeaches.map(
                    (beach) => Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: favoriteCard(context, beach),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.lightTurquoise,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.favorite_border,
                          color: AppTheme.secondary,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Vos envies restent ici. Explorez les '
                            'plages pour ajouter d’autres coups de cœur.',
                            style: TextStyle(
                              color: AppTheme.secondary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget favoriteCard(BuildContext context, Beach beach) {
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
                  height: 180,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  top: 12,
                  right: 12,
                  child: IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.secondary,
                    ),
                    onPressed: () {
                      FavoritesService.removeFavorite(beach);
                    },
                    icon: const Icon(Icons.favorite),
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

                      TextButton(
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          foregroundColor: AppTheme.secondary,
                          alignment: Alignment.centerLeft,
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
                        child: const Text('Voir les détails →'),
                      ),
                    ],
                  ),
                ),

                OutlinedButton.icon(
                  onPressed: () {
                    FavoritesService.removeFavorite(beach);
                  },
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 18,
                  ),
                  label: const Text('Retirer'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}