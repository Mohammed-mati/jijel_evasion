import 'package:flutter/material.dart';

import '../services/maps_service.dart';
import '../theme/app_theme.dart';

class MapsActions extends StatelessWidget {
  final String destination;

  const MapsActions({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,

      children: [
        ElevatedButton.icon(
          onPressed: () {
            MapsService.ouvrirCarte(context, destination);
          },

          icon: const Icon(Icons.map_rounded),

          label: const Text('Google Maps'),

          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.secondary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(16),
          ),
        ),

        OutlinedButton.icon(
          onPressed: () {
            MapsService.ouvrirItineraire(context, destination);
          },

          icon: const Icon(Icons.navigation_rounded),

          label: const Text('Itinéraire GPS'),

          style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
        ),
      ],
    );
  }
}
