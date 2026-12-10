import 'package:flutter/material.dart';
import '../models/escapade.dart';
import '../services/escapade_service.dart';
import 'escapade_form_page.dart';

class EscapadesPage extends StatefulWidget {
  const EscapadesPage({super.key});

  @override
  State<EscapadesPage> createState() =>
      _EscapadesPageState();
}

class _EscapadesPageState extends State<EscapadesPage> {
  final _service = EscapadeService();

  final Color bleu = const Color(0xFF203687);
  final Color turquoise = const Color(0xFF008F87);
  final Color fond = const Color(0xFFF2F5F7);

  List<Escapade> escapades = [];

  bool chargement = true;
  bool erreur = false;

  @override
  void initState() {
    super.initState();
    chargerEscapades();
  }

  Future<void> chargerEscapades() async {
    try {
      final resultat = await _service.getEscapades();

      if (!mounted) return;

      setState(() {
        escapades = resultat;
        chargement = false;
        erreur = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        chargement = false;
        erreur = true;
      });
    }
  }

  Future<void> ouvrirFormulaire({
    Escapade? escapade,
  }) async {
    final resultat = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => EscapadeFormPage(
          escapade: escapade,
        ),
      ),
    );

    if (resultat == true && mounted) {
      await chargerEscapades();
    }
  }

  Future<void> supprimer(Escapade escapade) async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Supprimer l'escapade"),
          content: Text(
            'Voulez-vous supprimer votre escapade à '
            '${escapade.plage} ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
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

    if (confirmation == true && mounted) {
      try {
        await _service.supprimer(escapade.id);
        await chargerEscapades();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Escapade supprimée.'),
          ),
        );
      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Impossible de supprimer.'),
          ),
        );
      }
    }
  }

  String imagePlage(String plage) {
    switch (plage) {
      case 'Plage Rouge':
        return 'assets/images/plage_rouge.jpg';

      case 'Kotama':
        return 'assets/images/kotama.jpg';

      case 'Les Aftis':
        return 'assets/images/aftis.jpg';

      default:
        return 'assets/images/jijel.jpg';
    }
  }

  String afficherDate(String valeur) {
    final date = DateTime.tryParse(valeur);

    if (date == null) return valeur;

    return '${date.day}/${date.month}/${date.year}';
  }

  Widget carteEscapade(Escapade escapade) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(22),
            ),
            child: Image.asset(
              imagePlage(escapade.plage),
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  escapade.plage,
                  style: TextStyle(
                    color: bleu,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      color: turquoise,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(afficherDate(escapade.date)),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      color: turquoise,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '${escapade.personnes} personne(s)',
                    ),
                  ],
                ),

                if (escapade.notes.isNotEmpty) ...[
                  const SizedBox(height: 15),
                  Text(
                    escapade.notes,
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        ouvrirFormulaire(
                          escapade: escapade,
                        );
                      },
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Modifier'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: turquoise,
                      ),
                    ),

                    OutlinedButton.icon(
                      onPressed: () {
                        supprimer(escapade);
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Supprimer'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget aucuneEscapade() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(35),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Icon(
            Icons.calendar_month_outlined,
            size: 65,
            color: turquoise,
          ),

          const SizedBox(height: 20),

          Text(
            'Aucune escapade',
            style: TextStyle(
              color: bleu,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Planifiez votre prochaine visite '
            'sur les plages de Jijel.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fond,
      appBar: AppBar(
        backgroundColor: fond,
        foregroundColor: bleu,
        title: const Text('Jijel Évasion'),
      ),

      body: chargement
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : erreur
              ? Center(
                  child: TextButton(
                    onPressed: chargerEscapades,
                    child: const Text('Réessayer'),
                  ),
                )
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 550,
                    ),
                    child: ListView(
                      padding: const EdgeInsets.all(24),
                      children: [
                        Text(
                          'Mes escapades',
                          style: TextStyle(
                            color: bleu,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          '${escapades.length} escapade(s) '
                          'planifiée(s).',
                          style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 25),

                        ElevatedButton.icon(
                          onPressed: () {
                            ouvrirFormulaire();
                          },
                          icon: const Icon(Icons.add),
                          label: const Text(
                            'Planifier une escapade',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: bleu,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(18),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        if (escapades.isEmpty)
                          aucuneEscapade()
                        else
                          ...escapades.map(carteEscapade),
                      ],
                    ),
                  ),
                ),
    );
  }
}