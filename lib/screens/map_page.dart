import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../theme/app_theme.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController mapController = MapController();

  static const LatLng jijel = LatLng(36.8210, 5.7667);

  bool cartePrete = false;

  final destinations = const [
    {'nom': 'Jijel', 'position': LatLng(36.8210, 5.7667)},
    {'nom': 'Plage Rouge', 'position': LatLng(36.7950, 5.6650)},
    {'nom': 'Kotama', 'position': LatLng(36.8160, 5.7800)},
    {'nom': 'Les Aftis', 'position': LatLng(36.7060, 5.5390)},
  ];

  @override
  void dispose() {
    mapController.dispose();
    super.dispose();
  }

  void modifierZoom(double valeur) {
    if (!cartePrete) return;

    final camera = mapController.camera;

    mapController.move(
      camera.center,
      (camera.zoom + valeur).clamp(5.0, 18.0).toDouble(),
    );
  }

  void afficherDestination(String nom) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.beach_access_rounded,
                  size: 50,
                  color: AppTheme.turquoise,
                ),
                const SizedBox(height: 15),
                Text(nom, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 10),
                const Text('Destination touristique de Jijel'),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Fermer'),
                ),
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

      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(
              gradient: AppTheme.premiumGradient,
              borderRadius: BorderRadius.circular(25),
            ),

            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.map_rounded, color: Colors.white, size: 35),

                SizedBox(height: 12),

                Text(
                  'Explorez Jijel',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  'Découvrez les destinations sur la carte.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),

              child: ClipRRect(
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
                          if (!mounted) return;

                          setState(() {
                            cartePrete = true;
                          });
                        },
                      ),

                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',

                          userAgentPackageName: 'com.example.jijel_evasion',
                        ),

                        MarkerLayer(
                          markers: destinations.map((destination) {
                            final nom = destination['nom'] as String;

                            final position = destination['position'] as LatLng;

                            return Marker(
                              point: position,
                              width: 65,
                              height: 65,

                              child: GestureDetector(
                                onTap: () => afficherDestination(nom),

                                child: const Icon(
                                  Icons.location_on_rounded,
                                  color: AppTheme.danger,
                                  size: 48,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),

                    Positioned(
                      right: 5,
                      bottom: 5,

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),

                        child: const Text(
                          '© OpenStreetMap contributors',
                          style: TextStyle(color: Colors.black87, fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(20),
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                IconButton(
                  tooltip: 'Zoom avant',

                  onPressed: cartePrete ? () => modifierZoom(1) : null,

                  icon: const Icon(Icons.add_circle_outline),
                ),

                IconButton(
                  tooltip: 'Recentrer sur Jijel',

                  onPressed: cartePrete
                      ? () => mapController.move(jijel, 10)
                      : null,

                  icon: const Icon(Icons.my_location_rounded),
                ),

                IconButton(
                  tooltip: 'Zoom arrière',

                  onPressed: cartePrete ? () => modifierZoom(-1) : null,

                  icon: const Icon(Icons.remove_circle_outline),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
