import 'package:flutter/material.dart';

import '../models/beach.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import 'beach_details_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ValueListenableBuilder<List<String>>(
      valueListenable: FavoritesService.favorites,

      builder: (context, favorites, child) {
        final favoriteBeaches = beaches
            .where((beach) => favorites.contains(beach.name))
            .toList();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  construireBanniere(favoriteBeaches.length),

                  const SizedBox(height: 30),

                  Text(
                    'Mes destinations préférées',

                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : AppTheme.primary,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Retrouvez les endroits qui vous font rêver.',

                    style: TextStyle(
                      fontSize: 14,
                      color: isDark ? Colors.white70 : AppTheme.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 24),

                  if (favoriteBeaches.isEmpty)
                    construireEtatVide(isDark)
                  else
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = constraints.maxWidth >= 750 ? 2 : 1;

                        const spacing = 20.0;

                        final width =
                            (constraints.maxWidth - (columns - 1) * spacing) /
                            columns;

                        return Wrap(
                          spacing: spacing,
                          runSpacing: spacing,

                          children: List.generate(
                            favoriteBeaches.length,
                            (index) => SizedBox(
                              width: width,

                              child: construireCarte(
                                context,
                                favoriteBeaches[index],
                                index,
                                isDark,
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
        );
      },
    );
  }

  // BANNIERE PREMIUM

  Widget construireBanniere(int nombre) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(26),

      decoration: BoxDecoration(
        gradient: AppTheme.premiumGradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: AppTheme.premiumShadow,
      ),

      child: Stack(
        children: [
          Positioned(
            right: -10,
            top: -10,

            child: Icon(
              Icons.favorite_rounded,
              size: 150,

              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Container(
                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Icon(
                  Icons.favorite_rounded,
                  color: AppTheme.gold,
                  size: 32,
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Mes favoris',

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Les plus beaux souvenirs commencent ici.',

                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),

                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),

                  borderRadius: BorderRadius.circular(18),
                ),

                child: Text(
                  '$nombre destination${nombre > 1 ? 's' : ''}',

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // AUCUN FAVORI

  Widget construireEtatVide(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(35),

      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : Colors.white,

        borderRadius: BorderRadius.circular(30),
        boxShadow: AppTheme.premiumShadow,
      ),

      child: Column(
        children: [
          Container(
            width: 110,
            height: 110,

            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.turquoise.withValues(alpha: 0.12),
            ),

            child: const Icon(
              Icons.favorite_border_rounded,
              size: 55,
              color: AppTheme.turquoise,
            ),
          ),

          const SizedBox(height: 25),

          Text(
            'Aucun favori pour le moment',

            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppTheme.primary,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            'Explorez les plages de Jijel et ajoutez '
            'vos destinations préférées en cliquant sur le cœur.',

            textAlign: TextAlign.center,

            style: TextStyle(
              color: isDark ? Colors.white70 : AppTheme.textSecondary,

              fontSize: 15,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  // CARTE PREMIUM

  Widget construireCarte(
    BuildContext context,
    Beach beach,
    int index,
    bool isDark,
  ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),

      duration: Duration(milliseconds: 450 + index * 120),

      curve: Curves.easeOutCubic,

      builder: (context, value, child) {
        return Opacity(
          opacity: value,

          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkCard : Colors.white,

          borderRadius: BorderRadius.circular(28),
          boxShadow: AppTheme.premiumShadow,
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Stack(
                children: [
                  Hero(
                    tag: 'beach-${beach.name}',

                    child: Image.asset(
                      beach.image,
                      width: double.infinity,
                      height: 240,
                      fit: BoxFit.cover,

                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 240,
                          color: AppTheme.primary,

                          child: const Center(
                            child: Icon(
                              Icons.beach_access,
                              color: Colors.white,
                              size: 60,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Positioned.fill(
                    child: DecoratedBox(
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

                  // BOUTON SUPPRIMER
                  Positioned(
                    top: 15,
                    right: 15,

                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),

                      child: IconButton(
                        tooltip: 'Retirer des favoris',

                        icon: const Icon(
                          Icons.favorite_rounded,
                          color: AppTheme.danger,
                        ),

                        onPressed: () {
                          supprimerFavori(context, beach);
                        },
                      ),
                    ),
                  ),

                  // ETIQUETTE
                  Positioned(
                    top: 18,
                    left: 15,

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: AppTheme.secondary,
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: const Text(
                        'COUP DE CŒUR',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,

                    child: Text(
                      beach.name,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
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

                        const SizedBox(width: 6),

                        Expanded(
                          child: Text(
                            beach.subtitle,

                            style: TextStyle(
                              color: isDark
                                  ? Colors.white70
                                  : AppTheme.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    Text(
                      beach.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                        color: isDark ? Colors.white70 : AppTheme.textSecondary,

                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.explore_outlined),

                        label: const Text('Découvrir la destination'),

                        onPressed: () {
                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (context) =>
                                  BeachDetailsPage(beach: beach),
                            ),
                          );
                        },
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
  }

  // CONFIRMATION DE SUPPRESSION

  Future<void> supprimerFavori(BuildContext context, Beach beach) async {
    final confirmation = await showDialog<bool>(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),

          title: const Text('Retirer des favoris ?'),

          content: Text(
            'Voulez-vous retirer ${beach.name} '
            'de vos destinations préférées ?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },

              child: const Text('Annuler'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.danger,
                foregroundColor: Colors.white,
              ),

              onPressed: () {
                Navigator.pop(dialogContext, true);
              },

              child: const Text('Retirer'),
            ),
          ],
        );
      },
    );

    if (confirmation != true || !context.mounted) {
      return;
    }

    try {
      await FavoritesService.removeFavorite(beach);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${beach.name} retirée des favoris.'),

          action: SnackBarAction(
            label: 'Annuler',
            textColor: AppTheme.gold,

            onPressed: () async {
              if (!FavoritesService.isFavorite(beach)) {
                await FavoritesService.toggleFavorite(beach);
              }
            },
          ),
        ),
      );
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible de modifier les favoris.')),
      );
    }
  }
}
