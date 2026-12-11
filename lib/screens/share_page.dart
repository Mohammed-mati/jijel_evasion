import 'package:flutter/material.dart';

import '../models/beach.dart';
import '../models/tourist_site.dart';
import '../theme/app_theme.dart';
import '../widgets/share_destination.dart';

class ShareItem {
  final String nom;
  final String image;
  final String localisation;
  final String description;
  final String categorie;

  const ShareItem({
    required this.nom,
    required this.image,
    required this.localisation,
    required this.description,
    required this.categorie,
  });
}

class SharePage extends StatefulWidget {
  const SharePage({super.key});

  @override
  State<SharePage> createState() => _SharePageState();
}

class _SharePageState extends State<SharePage> {
  ShareItem? selection;

  final List<ShareItem> destinations = [
    ...beaches.map(
      (plage) => ShareItem(
        nom: plage.name,
        image: plage.image,
        localisation: plage.subtitle,
        description: plage.description,
        categorie: 'Plage',
      ),
    ),

    ...touristSites.map(
      (site) => ShareItem(
        nom: site.name,
        image: site.image,
        localisation: site.location,
        description: site.description,
        categorie: 'Site touristique',
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final destination = selection;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Partager une destination'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),

                  decoration: BoxDecoration(
                    gradient: AppTheme.premiumGradient,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: AppTheme.premiumShadow,
                  ),

                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Icon(Icons.share_rounded, color: AppTheme.gold, size: 55),

                      SizedBox(height: 15),

                      Text(
                        'Partagez la beauté de Jijel',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 12),

                      Text(
                        'Invitez vos proches à découvrir les plus belles destinations.',

                        style: TextStyle(color: Colors.white70, fontSize: 17),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                Text(
                  'Choisir une destination',

                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Container(
                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(20),

                    border: Border.all(color: colors.outlineVariant),
                  ),

                  child: DropdownButton<ShareItem>(
                    value: selection,
                    isExpanded: true,

                    underline: const SizedBox.shrink(),

                    hint: const Text('Sélectionner une destination'),

                    items: destinations.map((element) {
                      return DropdownMenuItem<ShareItem>(
                        value: element,

                        child: Text(
                          '${element.nom} - ${element.categorie}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),

                    onChanged: (valeur) {
                      setState(() {
                        selection = valeur;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 25),

                if (destination == null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(40),

                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(25),
                    ),

                    child: const Column(
                      children: [
                        Icon(
                          Icons.travel_explore_rounded,
                          color: AppTheme.turquoise,
                          size: 80,
                        ),

                        SizedBox(height: 20),

                        Text(
                          'Sélectionnez une destination',

                          textAlign: TextAlign.center,

                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          'Choisissez une plage ou un site touristique à partager.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                else ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(25),

                    child: Image.asset(
                      destination.image,
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,

                      errorBuilder: (_, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: 300,
                          color: AppTheme.primary,

                          child: const Center(
                            child: Icon(
                              Icons.landscape_rounded,
                              color: Colors.white,
                              size: 80,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 25),

                  ShareDestination(
                    nom: destination.nom,
                    localisation: destination.localisation,
                    description: destination.description,
                  ),
                ],

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
