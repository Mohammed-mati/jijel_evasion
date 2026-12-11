import 'package:flutter/material.dart';

import '../services/share_service.dart';
import '../theme/app_theme.dart';

class ShareDestination extends StatelessWidget {
  final String nom;
  final String localisation;
  final String description;

  const ShareDestination({
    super.key,
    required this.nom,
    required this.localisation,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),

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
                  Icons.share_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              const SizedBox(width: 15),

              const Expanded(
                child: Text(
                  'Partagez cette destination',

                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            'Faites découvrir $nom à vos amis et à votre famille.',

            style: TextStyle(
              color: colors.onSurfaceVariant,
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              gradient: AppTheme.premiumGradient,
              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Icon(
                  Icons.travel_explore_rounded,
                  color: AppTheme.gold,
                  size: 35,
                ),

                const SizedBox(height: 12),

                Text(
                  nom,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  localisation,

                  style: const TextStyle(color: AppTheme.gold),
                ),

                const SizedBox(height: 12),

                Text(
                  description,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(color: Colors.white70, height: 1.5),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Jijel Évasion Premium',

                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          LayoutBuilder(
            builder: (context, constraints) {
              final largeur = constraints.maxWidth >= 500
                  ? (constraints.maxWidth - 15) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 15,
                runSpacing: 15,

                children: [
                  SizedBox(
                    width: largeur,

                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.share_rounded),

                      label: const Text('Partager'),

                      onPressed: () {
                        ShareService.partager(
                          context,
                          nom: nom,
                          localisation: localisation,
                          description: description,
                        );
                      },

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
                      icon: const Icon(Icons.copy_rounded),

                      label: const Text('Copier le message'),

                      onPressed: () {
                        ShareService.copier(
                          context,
                          nom: nom,
                          localisation: localisation,
                          description: description,
                        );
                      },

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

          const Wrap(
            spacing: 10,
            runSpacing: 10,

            children: [
              Chip(
                avatar: Icon(Icons.chat_rounded, color: Colors.green),
                label: Text('WhatsApp'),
              ),

              Chip(
                avatar: Icon(Icons.message_rounded, color: Colors.blue),
                label: Text('Messenger'),
              ),

              Chip(
                avatar: Icon(Icons.email_rounded, color: Colors.orange),
                label: Text('Courriel'),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            'Les applications de partage disponibles dépendent de votre appareil.',

            style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
