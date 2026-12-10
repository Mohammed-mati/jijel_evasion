import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/escapade.dart';

class EscapadeService {
  static const String key = 'escapades';

  // READ
  Future<List<Escapade>> getEscapades() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(key);

    if (data == null) {
      return [];
    }

    final List<dynamic> liste = jsonDecode(data);

    return liste
        .map((item) => Escapade.fromJson(item))
        .toList();
  }

  // Sauvegarder
  Future<void> sauvegarder(List<Escapade> escapades) async {
    final prefs = await SharedPreferences.getInstance();

    final data = jsonEncode(
      escapades.map((e) => e.toJson()).toList(),
    );

    await prefs.setString(key, data);
  }

  // CREATE
  Future<void> ajouter(Escapade escapade) async {
    final escapades = await getEscapades();

    escapades.add(escapade);

    await sauvegarder(escapades);
  }

  // UPDATE
  Future<void> modifier(Escapade escapade) async {
    final escapades = await getEscapades();

    final index = escapades.indexWhere(
      (e) => e.id == escapade.id,
    );

    if (index != -1) {
      escapades[index] = escapade;
      await sauvegarder(escapades);
    }
  }

  // DELETE
  Future<void> supprimer(String id) async {
    final escapades = await getEscapades();

    escapades.removeWhere((e) => e.id == id);

    await sauvegarder(escapades);
  }
}