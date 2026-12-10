import 'package:flutter/material.dart';
import '../models/escapade.dart';
import '../services/escapade_service.dart';

class EscapadeFormPage extends StatefulWidget {
  final Escapade? escapade;

  const EscapadeFormPage({
    super.key,
    this.escapade,
  });

  @override
  State<EscapadeFormPage> createState() =>
      _EscapadeFormPageState();
}

class _EscapadeFormPageState extends State<EscapadeFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _service = EscapadeService();

  final _personnesController = TextEditingController();
  final _notesController = TextEditingController();

  final Color bleu = const Color(0xFF203687);
  final Color turquoise = const Color(0xFF008F87);
  final Color fond = const Color(0xFFF2F5F7);

  String plage = 'Plage Rouge';
  DateTime? date;
  bool enregistrement = false;

  @override
  void initState() {
    super.initState();

    if (widget.escapade != null) {
      plage = widget.escapade!.plage;
      date = DateTime.tryParse(widget.escapade!.date);

      _personnesController.text =
          widget.escapade!.personnes.toString();

      _notesController.text = widget.escapade!.notes;
    } else {
      _personnesController.text = '1';
    }
  }

  @override
  void dispose() {
    _personnesController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> choisirDate() async {
    final maintenant = DateTime.now();

    final resultat = await showDatePicker(
      context: context,
      initialDate: date ?? maintenant,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (resultat != null && mounted) {
      setState(() {
        date = resultat;
      });
    }
  }

  Future<void> enregistrer() async {
    if (enregistrement) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (date == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez choisir une date.'),
        ),
      );
      return;
    }

    setState(() {
      enregistrement = true;
    });

    final escapade = Escapade(
      id: widget.escapade?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      plage: plage,
      date: date!.toIso8601String(),
      personnes: int.parse(_personnesController.text),
      notes: _notesController.text.trim(),
    );

    try {
      if (widget.escapade == null) {
        await _service.ajouter(escapade);
      } else {
        await _service.modifier(escapade);
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        enregistrement = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Erreur lors de l'enregistrement."),
        ),
      );
    }
  }

  String afficherDate() {
    if (date == null) {
      return 'Choisir une date';
    }

    return '${date!.day}/${date!.month}/${date!.year}';
  }

  InputDecoration decoration(
    String texte,
    IconData icone,
  ) {
    return InputDecoration(
      labelText: texte,
      prefixIcon: Icon(icone, color: turquoise),
      filled: true,
      fillColor: fond,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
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
        title: Text(
          widget.escapade == null
              ? 'Nouvelle escapade'
              : "Modifier l'escapade",
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 500,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: bleu,
                    child: const Icon(
                      Icons.calendar_month,
                      color: Colors.white,
                      size: 36,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'Planifiez votre évasion',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: bleu,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Préparez votre prochaine aventure à Jijel.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF64748B),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.stretch,
                      children: [
                        DropdownButtonFormField<String>(
                          initialValue: plage,
                          decoration: decoration(
                            'Choisir une plage',
                            Icons.beach_access,
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Plage Rouge',
                              child: Text('Plage Rouge'),
                            ),
                            DropdownMenuItem(
                              value: 'Kotama',
                              child: Text('Kotama'),
                            ),
                            DropdownMenuItem(
                              value: 'Les Aftis',
                              child: Text('Les Aftis'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                plage = value;
                              });
                            }
                          },
                        ),

                        const SizedBox(height: 18),

                        OutlinedButton.icon(
                          onPressed: choisirDate,
                          icon: const Icon(
                            Icons.calendar_today,
                          ),
                          label: Text(afficherDate()),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: turquoise,
                            padding: const EdgeInsets.all(18),
                          ),
                        ),

                        const SizedBox(height: 18),

                        TextFormField(
                          controller: _personnesController,
                          keyboardType: TextInputType.number,
                          decoration: decoration(
                            'Nombre de personnes',
                            Icons.people_outline,
                          ),
                          validator: (value) {
                            final nombre =
                                int.tryParse(value ?? '');

                            if (nombre == null || nombre < 1) {
                              return 'Entrez un nombre valide.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        TextFormField(
                          controller: _notesController,
                          maxLines: 4,
                          decoration: decoration(
                            'Notes personnelles',
                            Icons.edit_note,
                          ),
                        ),

                        const SizedBox(height: 25),

                        ElevatedButton.icon(
                          onPressed: enregistrement
                              ? null
                              : enregistrer,
                          icon: const Icon(Icons.save_outlined),
                          label: Text(
                            enregistrement
                                ? 'Enregistrement...'
                                : 'Enregistrer',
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}