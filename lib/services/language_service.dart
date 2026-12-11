import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService {
  static const String key = 'app_language';

  static final ValueNotifier<Locale> locale = ValueNotifier<Locale>(
    const Locale('fr'),
  );

  static const supportedLanguages = ['fr', 'ar', 'en'];

  static Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    final language = prefs.getString(key) ?? 'fr';

    locale.value = Locale(
      supportedLanguages.contains(language) ? language : 'fr',
    );
  }

  static Future<void> setLanguage(String language) async {
    if (!supportedLanguages.contains(language)) {
      return;
    }

    final prefs = await SharedPreferences.getInstance();

    final success = await prefs.setString(key, language);

    if (!success) {
      throw Exception('Impossible de sauvegarder la langue.');
    }

    locale.value = Locale(language);
  }
}
