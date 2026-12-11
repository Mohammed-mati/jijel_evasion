import 'package:flutter/material.dart';

import '../models/beach.dart';
import '../models/tourist_site.dart';
import '../services/maps_service.dart';
import '../theme/app_theme.dart';
import 'map_page.dart';

class MapDestination {
  final String nom;
  final String image;
  final String categorie;

  const MapDestination({
    required this.nom,
    required this.image,
    required this.categorie,
  });
}

class GoogleMapsPage extends StatefulWidget {
  const GoogleMapsPage({super.key});

  @override
  State<GoogleMapsPage> createState() => _GoogleMapsPageState();
}

class _GoogleMapsPageState extends State<GoogleMapsPage> {
  String recherche = '';
  String categorie = 'Toutes';

  final List<MapDestination> destinations = [
    ...beaches.map(
      (plage) => MapDestination(
        nom: plage.name,
        image: plage.image,
        categorie: 'Plages',
      ),
    ),

    ...touristSites.map(
      (site) => MapDestination(
        nom: site.name,
        image: site.image,
        categorie: 'Sites touristiques',
      ),
    ),
  ];

  List<MapDestination> get destinationsFiltrees {
    return destinations.where((destination) {
      return destination.nom.toLowerCase().contains(
            recherche.toLowerCase().trim(),
          ) &&
          (categorie == 'Toutes' || destination.categorie == categorie);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Google Maps & GPS'), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                entete(),

                const SizedBox(height: 25),

                TextField(
                  onChanged: (valeur) {
                    setState(() {
                      recherche = valeur;
                    });
                  },

                  decoration: const InputDecoration(
                    hintText: 'Rechercher une destination...',

                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppTheme.turquoise,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,

                  children: ['Toutes', 'Plages', 'Sites touristiques'].map((
                    element,
                  ) {
                    return ChoiceChip(
                      label: Text(element),
                      selected: categorie == element,

                      onSelected: (_) {
                        setState(() {
                          categorie = element;
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 25),

                Text(
                  '${destinationsFiltrees.length} destinations',

                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                if (destinationsFiltrees.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),

                      child: Column(
                        children: [
                          Icon(
                            Icons.location_off_rounded,
                            size: 65,
                            color: AppTheme.turquoise,
                          ),

                          SizedBox(height: 15),

                          Text('Aucune destination trouvée'),
                        ],
                      ),
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      int colonnes = 1;

                      if (constraints.maxWidth >= 1000) {
                        colonnes = 3;
                      } else if (constraints.maxWidth >= 600) {
                        colonnes = 2;
                      }

                      final largeur =
                          (constraints.maxWidth - (colonnes - 1) * 20) /
                          colonnes;

                      return Wrap(
                        spacing: 20,
                        runSpacing: 20,

                        children: destinationsFiltrees.map((element) {
                          return SizedBox(
                            width: largeur,
                            child: carteDestination(element),
                          );
                        }).toList(),
                      );
                    },
                  ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget entete() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),

      decoration: BoxDecoration(
        gradient: AppTheme.premiumGradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: AppTheme.premiumShadow,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Icon(
            Icons.travel_explore_rounded,
            color: AppTheme.gold,
            size: 60,
          ),

          const SizedBox(height: 15),

          const Text(
            'Explorez Jijel avec le GPS',

            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Localisez votre destination et préparez votre itinéraire avec Google Maps.',

            style: TextStyle(color: Colors.white70, fontSize: 17, height: 1.5),
          ),

          const SizedBox(height: 20),

          Text(
            '${destinations.length} destinations à explorer',

            style: const TextStyle(
              color: AppTheme.gold,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Wrap(
            spacing: 15,
            runSpacing: 15,

            children: [
              ElevatedButton.icon(
                onPressed: () {
                  MapsService.ouvrirCarte(context, 'Jijel');
                },

                icon: const Icon(Icons.public_rounded),

                label: const Text('Ouvrir Google Maps'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.gold,
                  foregroundColor: AppTheme.primary,

                  padding: const EdgeInsets.all(18),
                ),
              ),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (_) => const MapPage()),
                  );
                },

                icon: const Icon(Icons.map_rounded),

                label: const Text('Carte interactive'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.secondary,
                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.all(18),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget carteDestination(MapDestination destination) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(25),

        border: Border.all(color: colors.outlineVariant),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      clipBehavior: Clip.antiAlias,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          SizedBox(
            height: 230,
            width: double.infinity,

            child: Stack(
              fit: StackFit.expand,

              children: [
                Image.asset(
                  destination.image,
                  fit: BoxFit.cover,

                  errorBuilder: (_, error, stackTrace) {
                    return Container(
                      color: AppTheme.primary,

                      child: const Center(
                        child: Icon(
                          Icons.landscape_rounded,
                          color: Colors.white,
                          size: 65,
                        ),
                      ),
                    );
                  },
                ),

                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,

                      colors: [Colors.transparent, Colors.black87],
                    ),
                  ),
                ),

                Positioned(
                  top: 15,
                  left: 15,

                  child: Container(
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: AppTheme.gold,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Icon(
                      Icons.location_on_rounded,
                      color: AppTheme.primary,
                    ),
                  ),
                ),

                Positioned(
                  bottom: 18,
                  left: 18,
                  right: 18,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        destination.categorie,

                        style: const TextStyle(
                          color: AppTheme.gold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        destination.nom,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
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
              children: [
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    onPressed: () {
                      MapsService.ouvrirCarte(
                        context,
                        '${destination.nom}, région de Jijel',
                      );
                    },

                    icon: const Icon(Icons.location_on_rounded),

                    label: const Text('Voir sur Google Maps'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.secondary,
                      foregroundColor: Colors.white,

                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,

                  child: OutlinedButton.icon(
                    onPressed: () {
                      MapsService.ouvrirItineraire(
                        context,
                        '${destination.nom}, région de Jijel',
                      );
                    },

                    icon: const Icon(Icons.directions_car_rounded),

                    label: const Text('Itinéraire GPS'),

                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.all(16),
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
