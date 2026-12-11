import 'package:flutter/material.dart';

import '../services/maps_service.dart';
import '../theme/app_theme.dart';

class DestinationLocation extends StatelessWidget {
  final String destination;
  final String localisation;

  const DestinationLocation({
    super.key,
    required this.destination,
    required this.localisation,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(25),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  gradient: AppTheme.turquoiseGradient,
                  borderRadius: BorderRadius.circular(18),
                ),

                child: const Icon(
                  Icons.location_on_rounded,
                  color: Colors.white,
                  size: 32,
                ),
              ),

              const SizedBox(width: 15),

              const Expanded(
                child: Text(
                  'Localisation & GPS',

                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(
              gradient: AppTheme.premiumGradient,
              borderRadius: BorderRadius.circular(22),
            ),

            child: Column(
              children: [
                const Icon(Icons.map_rounded, size: 75, color: AppTheme.gold),

                const SizedBox(height: 15),

                Text(
                  destination,
                  textAlign: TextAlign.center,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  localisation,
                  textAlign: TextAlign.center,

                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Algérie',

                  style: TextStyle(
                    color: AppTheme.gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          LayoutBuilder(
            builder: (context, constraints) {
              final largeur = constraints.maxWidth >= 550
                  ? (constraints.maxWidth - 15) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 15,
                runSpacing: 15,

                children: [
                  SizedBox(
                    width: largeur,

                    child: ElevatedButton.icon(
                      onPressed: () {
                        MapsService.ouvrirCarte(
                          context,
                          '$destination, $localisation',
                        );
                      },

                      icon: const Icon(Icons.location_on_rounded),

                      label: const Text('Voir sur Google Maps'),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.secondary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(18),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: largeur,

                    child: OutlinedButton.icon(
                      onPressed: () {
                        MapsService.ouvrirItineraire(
                          context,
                          '$destination, $localisation',
                        );
                      },

                      icon: const Icon(Icons.directions_car_rounded),

                      label: const Text('Itinéraire GPS'),

                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.all(18),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: AppTheme.turquoise.withValues(alpha: 0.10),

              borderRadius: BorderRadius.circular(15),
            ),

            child: Row(
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  color: AppTheme.turquoise,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    'Vérifiez la localisation dans Google Maps avant de commencer votre trajet.',

                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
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
