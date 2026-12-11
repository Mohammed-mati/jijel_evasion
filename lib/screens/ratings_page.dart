import 'package:flutter/material.dart';

import '../models/beach.dart';
import '../models/tourist_site.dart';
import '../models/rating.dart';
import '../services/rating_service.dart';
import '../theme/app_theme.dart';

class RatingsPage extends StatefulWidget {
  const RatingsPage({super.key});

  @override
  State<RatingsPage> createState() => _RatingsPageState();
}

class _RatingsPageState extends State<RatingsPage> {
  final RatingService service = RatingService();

  final TextEditingController commentaireController = TextEditingController();

  final List<String> destinations = {
    ...beaches.map((plage) => plage.name),
    ...touristSites.map((site) => site.name),
  }.toList();

  List<Rating> evaluations = [];

  String? destination;
  int note = 0;

  bool chargement = true;
  bool sauvegarde = false;
  bool erreur = false;

  @override
  void initState() {
    super.initState();
    chargerEvaluations();
  }

  @override
  void dispose() {
    commentaireController.dispose();
    super.dispose();
  }

  Future<void> chargerEvaluations() async {
    try {
      final resultat = await service.getRatings();

      if (!mounted) return;

      setState(() {
        evaluations = resultat;
        chargement = false;
        erreur = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        chargement = false;
        erreur = true;
      });
    }
  }

  double get moyenne {
    if (evaluations.isEmpty) return 0;

    final total = evaluations.fold<int>(
      0,
      (somme, evaluation) => somme + evaluation.stars,
    );

    return total / evaluations.length;
  }

  String get appreciation {
    switch (note) {
      case 1:
        return 'Très décevant';
      case 2:
        return 'Décevant';
      case 3:
        return 'Bien';
      case 4:
        return 'Très bien';
      case 5:
        return 'Excellent !';
      default:
        return 'Sélectionnez une note';
    }
  }

  void choisirDestination(String? valeur) {
    if (valeur == null) return;

    Rating? ancienneEvaluation;

    for (final evaluation in evaluations) {
      if (evaluation.destination == valeur) {
        ancienneEvaluation = evaluation;
        break;
      }
    }

    setState(() {
      destination = valeur;
      note = ancienneEvaluation?.stars ?? 0;

      commentaireController.text = ancienneEvaluation?.comment ?? '';
    });
  }

  Future<void> enregistrer() async {
    final messenger = ScaffoldMessenger.of(context);

    if (destination == null || note == 0) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Choisissez une destination et une note.'),
        ),
      );

      return;
    }

    setState(() {
      sauvegarde = true;
    });

    try {
      final evaluation = Rating(
        destination: destination!,
        stars: note,
        comment: commentaireController.text.trim(),
        date: DateTime.now().toIso8601String(),
      );

      await service.addRating(evaluation);

      if (!mounted) return;

      await chargerEvaluations();

      if (!mounted) return;

      setState(() {
        destination = null;
        note = 0;
        commentaireController.clear();
      });

      if (messenger.mounted) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Votre évaluation a été enregistrée !'),
            backgroundColor: AppTheme.secondary,
          ),
        );
      }
    } catch (_) {
      if (messenger.mounted) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Impossible de sauvegarder votre évaluation.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          sauvegarde = false;
        });
      }
    }
  }

  Future<void> supprimer(Rating evaluation) async {
    final messenger = ScaffoldMessenger.of(context);

    final confirmation = await showDialog<bool>(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer cette évaluation ?'),

          content: Text(
            'Voulez-vous supprimer votre avis sur '
            '${evaluation.destination} ?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },

              child: const Text('Annuler'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },

              child: const Text(
                'Supprimer',

                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirmation != true || !mounted) return;

    try {
      await service.deleteRating(evaluation.destination);

      if (!mounted) return;

      if (destination == evaluation.destination) {
        setState(() {
          destination = null;
          note = 0;
          commentaireController.clear();
        });
      }

      await chargerEvaluations();

      if (messenger.mounted) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Évaluation supprimée')),
        );
      }
    } catch (_) {
      if (messenger.mounted) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Erreur de suppression')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Mes évaluations'), centerTitle: true),

      body: chargement
          ? const Center(child: CircularProgressIndicator())
          : erreur
          ? Center(
              child: ElevatedButton.icon(
                onPressed: chargerEvaluations,
                icon: const Icon(Icons.refresh),
                label: const Text('Réessayer'),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(22),

              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      entete(),

                      const SizedBox(height: 25),

                      statistiques(),

                      const SizedBox(height: 25),

                      formulaire(),

                      const SizedBox(height: 30),

                      Text(
                        'Mes avis (${evaluations.length})',

                        style: TextStyle(
                          color: colors.onSurface,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      if (evaluations.isEmpty)
                        etatVide()
                      else
                        ...evaluations.reversed.map(carteEvaluation),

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

      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(Icons.star_rounded, color: AppTheme.gold, size: 60),

          SizedBox(height: 15),

          Text(
            'Partagez votre expérience',

            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 12),

          Text(
            'Évaluez les destinations que vous avez découvertes à Jijel.',

            style: TextStyle(color: Colors.white70, fontSize: 17),
          ),
        ],
      ),
    );
  }

  Widget statistiques() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final largeur = constraints.maxWidth >= 650
            ? (constraints.maxWidth - 30) / 3
            : constraints.maxWidth;

        return Wrap(
          spacing: 15,
          runSpacing: 15,

          children: [
            SizedBox(
              width: largeur,

              child: carteStatistique(
                Icons.rate_review_rounded,
                '${evaluations.length}',
                'Évaluations',
                AppTheme.turquoise,
              ),
            ),

            SizedBox(
              width: largeur,

              child: carteStatistique(
                Icons.star_rounded,
                evaluations.isEmpty ? '—' : moyenne.toStringAsFixed(1),
                'Ma note moyenne',
                Colors.orange,
              ),
            ),

            SizedBox(
              width: largeur,

              child: carteStatistique(
                Icons.favorite_rounded,
                '${evaluations.where((element) => element.stars == 5).length}',
                'Notes de 5 étoiles',
                Colors.red,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget carteStatistique(
    IconData icon,
    String valeur,
    String titre,
    Color couleur,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(25),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: couleur.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(icon, color: couleur, size: 32),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  valeur,

                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(titre, style: TextStyle(color: colors.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget formulaire() {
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
          const Text(
            'Évaluer une destination',

            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 25),

          DropdownButton<String>(
            value: destination,
            isExpanded: true,

            hint: const Text('Choisir une destination'),

            items: destinations.map((element) {
              return DropdownMenuItem<String>(
                value: element,
                child: Text(element),
              );
            }).toList(),

            onChanged: sauvegarde ? null : choisirDestination,
          ),

          const SizedBox(height: 30),

          Center(
            child: Wrap(
              alignment: WrapAlignment.center,

              children: List.generate(5, (index) {
                final actif = index < note;

                return IconButton(
                  tooltip: '${index + 1} étoile(s)',

                  onPressed: sauvegarde
                      ? null
                      : () {
                          setState(() {
                            note = index + 1;
                          });
                        },

                  icon: AnimatedScale(
                    scale: actif ? 1.1 : 1,
                    duration: const Duration(milliseconds: 200),

                    child: Icon(
                      actif ? Icons.star_rounded : Icons.star_border_rounded,

                      color: actif ? Colors.amber : colors.outline,

                      size: 40,
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 12),

          Center(
            child: Text(
              appreciation,

              style: const TextStyle(
                color: AppTheme.turquoise,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 25),

          TextField(
            controller: commentaireController,
            maxLines: 5,
            maxLength: 500,
            enabled: !sauvegarde,

            decoration: const InputDecoration(
              labelText: 'Votre commentaire',
              hintText: 'Racontez votre expérience...',

              prefixIcon: Icon(
                Icons.edit_note_rounded,
                color: AppTheme.turquoise,
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton.icon(
              onPressed: sauvegarde ? null : enregistrer,

              icon: sauvegarde
                  ? const SizedBox(
                      width: 20,
                      height: 20,

                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_rounded),

              label: Text(
                sauvegarde ? 'Enregistrement...' : 'Enregistrer mon évaluation',
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondary,
                foregroundColor: Colors.white,

                padding: const EdgeInsets.all(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget carteEvaluation(Rating evaluation) {
    final colors = Theme.of(context).colorScheme;

    final date = DateTime.tryParse(evaluation.date);

    final dateTexte = date == null
        ? ''
        : '${date.day}/${date.month}/${date.year}';

    return Container(
      width: double.infinity,

      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(22),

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
              const CircleAvatar(
                radius: 25,
                backgroundColor: AppTheme.lightTurquoise,

                child: Icon(
                  Icons.rate_review_rounded,
                  color: AppTheme.secondary,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      evaluation.destination,

                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      dateTexte,

                      style: TextStyle(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < evaluation.stars
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,

                color: Colors.amber,
                size: 27,
              );
            }),
          ),

          const SizedBox(height: 15),

          Text(
            evaluation.comment.isEmpty
                ? 'Aucun commentaire.'
                : evaluation.comment,

            style: TextStyle(
              color: colors.onSurfaceVariant,
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 15),

          Wrap(
            spacing: 12,
            runSpacing: 8,

            children: [
              OutlinedButton.icon(
                onPressed: sauvegarde
                    ? null
                    : () {
                        choisirDestination(evaluation.destination);
                      },

                icon: const Icon(Icons.edit_rounded),
                label: const Text('Modifier'),
              ),

              TextButton.icon(
                onPressed: sauvegarde ? null : () => supprimer(evaluation),

                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red,
                ),

                label: const Text(
                  'Supprimer',

                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget etatVide() {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(25),
      ),

      child: const Column(
        children: [
          Icon(Icons.star_border_rounded, size: 80, color: AppTheme.turquoise),

          SizedBox(height: 20),

          Text(
            'Aucune évaluation',

            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          Text(
            'Ajoutez votre première évaluation !',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
