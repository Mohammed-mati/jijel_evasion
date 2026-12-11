import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class ShareService {
  static String creerMessage({
    required String nom,
    required String localisation,
    required String description,
  }) {
    return '''
Découvrez $nom avec Jijel Évasion Premium !

Destination : $nom
Localisation : $localisation

$description

Explorez les trésors de Jijel en Algérie.

Jijel Évasion Premium
Application développée par Mohammed Mati.

#Jijel #Algerie #Tourisme #JijelEvasion
''';
  }

  static Future<void> partager(
    BuildContext context, {
    required String nom,
    required String localisation,
    required String description,
  }) async {
    final messenger = ScaffoldMessenger.of(context);

    final renderObject = context.findRenderObject();

    final origine = renderObject is RenderBox && renderObject.hasSize
        ? renderObject.localToGlobal(Offset.zero) & renderObject.size
        : null;

    final message = creerMessage(
      nom: nom,
      localisation: localisation,
      description: description,
    );

    try {
      final resultat = await SharePlus.instance.share(
        ShareParams(
          text: message,
          subject: 'Découvrez $nom',
          sharePositionOrigin: origine,
        ),
      );

      if (resultat.status == ShareResultStatus.unavailable) {
        await Clipboard.setData(ClipboardData(text: message));

        if (!messenger.mounted) return;

        messenger.showSnackBar(
          const SnackBar(
            content: Text('Message copié dans le presse-papiers.'),
          ),
        );
      }
    } catch (_) {
      if (!messenger.mounted) return;

      messenger.showSnackBar(
        const SnackBar(
          content: Text('Partage indisponible. Utilisez le bouton Copier.'),
        ),
      );
    }
  }

  static Future<void> copier(
    BuildContext context, {
    required String nom,
    required String localisation,
    required String description,
  }) async {
    final messenger = ScaffoldMessenger.of(context);

    try {
      await Clipboard.setData(
        ClipboardData(
          text: creerMessage(
            nom: nom,
            localisation: localisation,
            description: description,
          ),
        ),
      );

      if (!messenger.mounted) return;

      messenger.showSnackBar(
        const SnackBar(
          content: Text('Message copié avec succès !'),
          backgroundColor: Color(0xFF008F83),
        ),
      );
    } catch (_) {
      if (!messenger.mounted) return;

      messenger.showSnackBar(
        const SnackBar(content: Text('Impossible de copier le message.')),
      );
    }
  }
}
