import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MapsService {
  static Future<void> ouvrirCarte(
    BuildContext context,
    String destination,
  ) async {
    final messenger = ScaffoldMessenger.of(context);

    final uri = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': '$destination, Algérie',
    });

    try {
      final resultat = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!resultat) {
        throw Exception('Google Maps indisponible');
      }
    } catch (_) {
      if (!messenger.mounted) return;

      messenger.showSnackBar(
        const SnackBar(content: Text('Impossible d’ouvrir Google Maps.')),
      );
    }
  }

  static Future<void> ouvrirItineraire(
    BuildContext context,
    String destination,
  ) async {
    final messenger = ScaffoldMessenger.of(context);

    final uri = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': '$destination, Algérie',
      'travelmode': 'driving',
      'dir_action': 'navigate',
    });

    try {
      final resultat = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!resultat) {
        throw Exception('Itinéraire indisponible');
      }
    } catch (_) {
      if (!messenger.mounted) return;

      messenger.showSnackBar(
        const SnackBar(content: Text('Impossible de lancer l’itinéraire.')),
      );
    }
  }
}
