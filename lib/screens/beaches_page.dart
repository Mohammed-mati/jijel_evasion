import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'beach_details_page.dart';

class BeachesPage extends StatelessWidget {
  const BeachesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        foregroundColor: AppTheme.primary,
        automaticallyImplyLeading: false,

        title: const Row(
          children: [
            CircleAvatar(
              backgroundColor: AppTheme.primary,
              child: Icon(
                Icons.anchor,
                color: Colors.white,
              ),
            ),

            SizedBox(width: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Jijel Évasion',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                  ),
                ),

                Text(
                  'Découvrez les plages de Jijel',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profil : bientôt disponible'),
                ),
              );
            },

            icon: const CircleAvatar(
              backgroundColor: AppTheme.lightTurquoise,
              child: Icon(
                Icons.person_outline,
                color: AppTheme.secondary,
              ),
            ),
          ),

          const SizedBox(width: 10),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Les plages de Jijel',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  '3 idées pour votre prochaine escapade.',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppTheme.textSecondary,
                  ),
                ),

                const SizedBox(height: 20),

                beachCard(
                  context,
                  'Plage Rouge',
                  'Une envie d’évasion',
                  'assets/images/plage_rouge.jpg',
                  'Découvrez la Plage Rouge et profitez '
                      'du paysage méditerranéen de Jijel. '
                      'Une destination pour se détendre, '
                      'admirer la mer et passer un moment '
                      'agréable au bord de l’eau.',
                ),

                const SizedBox(height: 16),

                beachCard(
                  context,
                  'Kotama',
                  'Une pause au bord de l’eau',
                  'assets/images/kotama.jpg',
                  'La plage Kotama vous invite à profiter '
                      'du littoral de Jijel. Découvrez une '
                      'ambiance méditerranéenne et partagez '
                      'des moments agréables en famille '
                      'ou entre amis.',
                ),

                const SizedBox(height: 16),

                beachCard(
                  context,
                  'Les Aftis',
                  'Entre mer et nature',
                  'assets/images/aftis.jpg',
                  'Envie d’une parenthèse au bord de la mer ? '
                      'Les Aftis invitent à profiter du littoral '
                      'de Jijel, entre détente sur le sable '
                      'et promenade face à l’eau.',
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        backgroundColor: Colors.white,
        selectedItemColor: AppTheme.secondary,
        unselectedItemColor: AppTheme.textSecondary,

        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
          } else if (index == 2) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Favoris : bientôt disponible'),
              ),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Accueil',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Plages',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favoris',
          ),
        ],
      ),
    );
  }

  Widget beachCard(
    BuildContext context,
    String name,
    String description,
    String image,
    String details,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),

            child: Stack(
              children: [
                Image.asset(
                  image,
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: const Text(
                      'Visuel d’ambiance',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),

            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        description,
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.lightTurquoise,
                    foregroundColor: AppTheme.secondary,
                  ),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BeachDetailsPage(
                          name: name,
                          image: image,
                          description: details,
                        ),
                      ),
                    );
                  },

                  icon: const Icon(Icons.arrow_outward),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}