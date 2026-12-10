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
  final TextEditingController searchController = TextEditingController();

  String recherche = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final plagesFiltrees = beaches.where((beach) {
      final texte = recherche.toLowerCase().trim();

      return beach.name.toLowerCase().contains(texte) ||
          beach.subtitle.toLowerCase().contains(texte);
    }).toList();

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
                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),

                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.primary, AppTheme.secondary],
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primary.withValues(alpha: 0.20),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Icon(Icons.beach_access, color: Colors.white, size: 38),

                    SizedBox(height: 15),

                    Text(
                      'Explorez Jijel',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Découvrez les plus belles plages '
                      'du littoral méditerranéen.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: TextField(
                  controller: searchController,

                  onChanged: (value) {
                    setState(() {
                      recherche = value;
                    });
                  },

                  decoration: InputDecoration(
                    hintText: 'Rechercher une plage...',

                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppTheme.secondary,
                    ),

                    suffixIcon: recherche.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              searchController.clear();

                              setState(() {
                                recherche = '';
                              });
                            },
                            icon: const Icon(Icons.close),
                          )
                        : null,

                    filled: true,
                    fillColor: Colors.white,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Les plages de Jijel',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                '${plagesFiltrees.length} plage(s) à découvrir',
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 20),

              if (plagesFiltrees.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(35),

                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 70,
                          color: AppTheme.secondary.withValues(alpha: 0.5),
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          'Aucune plage trouvée',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primary,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Essayez une autre recherche.',
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ),

              ...plagesFiltrees.asMap().entries.map(
                (entry) => Padding(
                  key: ValueKey(entry.value.name),
                  padding: const EdgeInsets.only(bottom: 22),

                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: 1),

                    duration: Duration(milliseconds: 400 + entry.key * 150),

                    curve: Curves.easeOut,

                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,

                        child: Transform.translate(
                          offset: Offset(0, 25 * (1 - value)),
                          child: child,
                        ),
                      );
                    },

                    child: beachCard(context, entry.value),
                  ),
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
        borderRadius: BorderRadius.circular(26),

        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.09),
            blurRadius: 22,
            offset: const Offset(0, 10),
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
                    height: 230,
                    fit: BoxFit.cover,
                  ),
                ),

                Positioned.fill(
                  child: IgnorePointer(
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
                      color: Colors.white.withValues(alpha: 0.94),

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: const Row(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        Icon(
                          Icons.location_on,
                          color: AppTheme.secondary,
                          size: 16,
                        ),

                        SizedBox(width: 5),

                        Text(
                          'Jijel, Algérie',
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: 15,
                  right: 15,

                  child: ValueListenableBuilder<List<String>>(
                    valueListenable: FavoritesService.favorites,

                    builder: (context, favorites, child) {
                      final isFavorite = FavoritesService.isFavorite(beach);

                      return IconButton(
                        tooltip: isFavorite
                            ? 'Retirer des favoris'
                            : 'Ajouter aux favoris',

                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: isFavorite
                              ? Colors.red
                              : AppTheme.secondary,
                        ),

                        onPressed: () {
                          FavoritesService.toggleFavorite(beach);
                        },

                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),

                          transitionBuilder: (child, animation) {
                            return ScaleTransition(
                              scale: animation,
                              child: child,
                            );
                          },

                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,

                            key: ValueKey(isFavorite),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Positioned(
                  bottom: 18,
                  left: 20,
                  right: 20,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        beach.name,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Visuel d’ambiance',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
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
                    const Icon(Icons.waves, color: AppTheme.secondary),

                    const SizedBox(width: 10),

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
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => BeachDetailsPage(beach: beach),
                        ),
                      );
                    },

                    icon: const Icon(Icons.explore_outlined),

                    label: const Text('Découvrir cette plage'),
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
