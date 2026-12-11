import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/beach.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import 'beach_details_page.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController mapController = MapController();

  final TextEditingController rechercheController = TextEditingController();

  static const LatLng jijel = LatLng(36.8210, 5.7667);

  bool cartePrete = false;
  String recherche = '';

  // Coordonnees indicatives a verifier avant publication.
  final Map<String, LatLng> positions = {
    'Plage Rouge': const LatLng(36.7950, 5.6650),
    'Kotama': const LatLng(36.8160, 5.7800),
    'Les Aftis': const LatLng(36.7060, 5.5390),
    'Grand Phare': const LatLng(36.8190, 5.7060),
    'La Crique': const LatLng(36.8200, 5.7400),
    'Beni Belaïd': const LatLng(36.8890, 6.1050),
    'El Kennar': const LatLng(36.8300, 5.9850),
    'Tassoust': const LatLng(36.8150, 5.8560),
    'Bazoul': const LatLng(36.8200, 5.9250),
    'Sidi Abdelaziz': const LatLng(36.8550, 6.0550),
    "Oued Z'hor": const LatLng(36.9150, 6.2650),
    'Ziama Mansouriah': const LatLng(36.6740, 5.4780),
    'El Aouana': const LatLng(36.7700, 5.6100),
    'Ouled Bounar': const LatLng(36.8160, 5.7240),
    'Rocher Noir': const LatLng(36.7850, 5.6500),
  };

  @override
  void dispose() {
    rechercheController.dispose();
    mapController.dispose();
    super.dispose();
  }

  List<Beach> get destinations {
    return beaches.where((plage) {
      return plage.name.toLowerCase().contains(recherche.toLowerCase().trim());
    }).toList();
  }

  void centrerPlage(Beach plage) {
    final position = positions[plage.name];

    if (position != null && cartePrete) {
      mapController.move(position, 14);
    }
  }

  void modifierZoom(double valeur) {
    if (!cartePrete) return;

    final zoom = (mapController.camera.zoom + valeur)
        .clamp(5.0, 18.0)
        .toDouble();

    mapController.move(mapController.camera.center, zoom);
  }

  void afficherPlage(Beach plage) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),

      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(22),

                  child: Image.asset(
                    plage.image,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,

                    errorBuilder: (_, error, stackTrace) {
                      return Container(
                        height: 220,
                        color: AppTheme.primary,

                        child: const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            color: Colors.white,
                            size: 50,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  plage.name,

                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  plage.subtitle,

                  style: const TextStyle(
                    color: AppTheme.turquoise,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(plage.description, style: const TextStyle(height: 1.5)),

                const SizedBox(height: 12),

                const Text(
                  'Position indicative sur la carte.',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.explore),

                        label: const Text('Découvrir'),

                        onPressed: () {
                          Navigator.of(sheetContext).pop();

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BeachDetailsPage(beach: plage),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 12),

                    ValueListenableBuilder<List<String>>(
                      valueListenable: FavoritesService.favorites,

                      builder: (context, favoris, child) {
                        final actif = FavoritesService.isFavorite(plage);

                        return IconButton.filledTonal(
                          tooltip: 'Favoris',

                          onPressed: () async {
                            final messenger = ScaffoldMessenger.of(context);

                            try {
                              await FavoritesService.toggleFavorite(plage);
                            } catch (_) {
                              if (!messenger.mounted) return;

                              messenger.showSnackBar(
                                const SnackBar(
                                  content: Text('Impossible de sauvegarder.'),
                                ),
                              );
                            }
                          },

                          icon: Icon(
                            actif
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,

                            color: actif ? Colors.red : AppTheme.turquoise,
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Carte touristique'), centerTitle: true),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: AppTheme.premiumGradient,
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Icon(
                      Icons.public_rounded,
                      color: AppTheme.gold,
                      size: 35,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Explorez Jijel',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      '${positions.length} destinations sur la carte',

                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: rechercheController,

                onChanged: (valeur) {
                  setState(() {
                    recherche = valeur;
                  });
                },

                decoration: InputDecoration(
                  hintText: 'Rechercher une destination...',

                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppTheme.turquoise,
                  ),

                  suffixIcon: recherche.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close),

                          onPressed: () {
                            rechercheController.clear();

                            setState(() {
                              recherche = '';
                            });
                          },
                        )
                      : null,
                ),
              ),

              const SizedBox(height: 15),

              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final ordinateur = constraints.maxWidth >= 850;

                    if (ordinateur) {
                      return Row(
                        children: [
                          SizedBox(width: 310, child: listeDestinations()),

                          const SizedBox(width: 15),

                          Expanded(child: construireCarte()),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        Expanded(flex: 3, child: construireCarte()),

                        const SizedBox(height: 12),

                        Expanded(flex: 2, child: listeDestinations()),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Positions indicatives • OpenStreetMap',

                textAlign: TextAlign.center,

                style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget construireCarte() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),

      child: Stack(
        children: [
          FlutterMap(
            mapController: mapController,

            options: MapOptions(
              initialCenter: jijel,
              initialZoom: 10,
              minZoom: 5,
              maxZoom: 18,

              onMapReady: () {
                cartePrete = true;
              },
            ),

            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',

                userAgentPackageName: 'com.jijel.evasion',
              ),

              MarkerLayer(
                markers: destinations
                    .where((plage) => positions.containsKey(plage.name))
                    .map(
                      (plage) => Marker(
                        point: positions[plage.name]!,
                        width: 48,
                        height: 48,

                        child: GestureDetector(
                          onTap: () {
                            afficherPlage(plage);
                          },

                          child: Tooltip(
                            message: plage.name,

                            child: const Icon(
                              Icons.location_on_rounded,
                              color: Colors.red,
                              size: 45,

                              shadows: [
                                Shadow(color: Colors.black38, blurRadius: 10),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),

          Positioned(
            right: 12,
            bottom: 35,

            child: Column(
              children: [
                boutonCarte(Icons.add, 'Zoom avant', () => modifierZoom(1)),

                const SizedBox(height: 8),

                boutonCarte(
                  Icons.my_location_rounded,
                  'Recentrer sur Jijel',
                  () {
                    if (cartePrete) {
                      mapController.move(jijel, 10);
                    }
                  },
                ),

                const SizedBox(height: 8),

                boutonCarte(
                  Icons.remove,
                  'Zoom arrière',
                  () => modifierZoom(-1),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 5,
            left: 8,

            child: Container(
              padding: const EdgeInsets.all(5),
              color: Colors.white,

              child: const Text(
                '© OpenStreetMap contributors',
                style: TextStyle(color: Colors.black87, fontSize: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget boutonCarte(IconData icon, String titre, VoidCallback action) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      elevation: 4,
      borderRadius: BorderRadius.circular(15),

      child: IconButton(
        tooltip: titre,
        onPressed: action,
        icon: Icon(icon, color: AppTheme.turquoise),
      ),
    );
  }

  Widget listeDestinations() {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),

            child: Row(
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  color: AppTheme.turquoise,
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    '${destinations.length} destinations',

                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          Expanded(
            child: destinations.isEmpty
                ? const Center(child: Text('Aucune destination trouvée'))
                : ListView.separated(
                    itemCount: destinations.length,

                    separatorBuilder: (_, index) => const Divider(height: 1),

                    itemBuilder: (context, index) {
                      final plage = destinations[index];

                      return ListTile(
                        contentPadding: const EdgeInsets.all(10),

                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(12),

                          child: Image.asset(
                            plage.image,
                            width: 65,
                            height: 65,
                            fit: BoxFit.cover,

                            errorBuilder: (_, error, stackTrace) {
                              return const SizedBox(
                                width: 65,

                                child: Icon(
                                  Icons.beach_access,
                                  color: AppTheme.turquoise,
                                ),
                              );
                            },
                          ),
                        ),

                        title: Text(
                          plage.name,

                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: const Text('Afficher sur la carte'),

                        trailing: IconButton(
                          tooltip: 'Voir les détails',

                          icon: const Icon(
                            Icons.info_outline_rounded,
                            color: AppTheme.turquoise,
                          ),

                          onPressed: () {
                            afficherPlage(plage);
                          },
                        ),

                        onTap: () {
                          centrerPlage(plage);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
