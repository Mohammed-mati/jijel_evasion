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
        final plagesFavorites = beaches
            .where((beach) => favorites.contains(beach.name))
            .toList();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),

                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,

                        colors: [AppTheme.primary, AppTheme.secondary],
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primary.withValues(alpha: 0.18),

                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 38,
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          'Mes favoris',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          '${plagesFavorites.length} plage(s) '
                          'dans vos favoris.',

                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  if (plagesFavorites.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(40),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(26),
                      ),

                      child: const Column(
                        children: [
                          CircleAvatar(
                            radius: 45,
                            backgroundColor: AppTheme.lightTurquoise,

                            child: Icon(
                              Icons.favorite_border,
                              color: AppTheme.secondary,
                              size: 48,
                            ),
                          ),

                          SizedBox(height: 22),

                          Text(
                            'Aucun favori',

                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),

                          SizedBox(height: 12),

                          Text(
                            'Explorez les plages de Jijel '
                            'et ajoutez vos destinations préférées.',

                            textAlign: TextAlign.center,

                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 15,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),

                  ...plagesFavorites.map(
                    (beach) => Padding(
                      key: ValueKey(beach.name),

                      padding: const EdgeInsets.only(bottom: 22),

                      child: favoriteCard(context, beach),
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
        borderRadius: BorderRadius.circular(26),

        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.08),

            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),

            child: Stack(
              children: [
                Hero(
                  tag: 'beach-${beach.name}',

                  child: Image.asset(
                    beach.image,
                    width: double.infinity,
                    height: 220,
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
                          Colors.black.withValues(alpha: 0.65),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: 15,
                  right: 15,

                  child: IconButton(
                    tooltip: 'Retirer des favoris',

                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.danger,
                    ),

                    onPressed: () {
                      FavoritesService.removeFavorite(beach);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${beach.name} retirée des favoris.'),
                        ),
                      );
                    },

                    icon: const Icon(Icons.favorite),
                  ),
                ),

                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,

                  child: Text(
                    beach.name,

                    style: const TextStyle(
                      fontSize: 28,
                      color: Colors.white,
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
                      Icons.location_on_outlined,
                      color: AppTheme.secondary,
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        beach.subtitle,

                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => BeachDetailsPage(beach: beach),
                        ),
                      );
                    },

                    icon: const Icon(Icons.arrow_outward),

                    label: const Text('Voir les détails'),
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
