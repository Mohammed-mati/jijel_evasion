import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String key = 'theme_mode';

  static final ValueNotifier<ThemeMode> themeMode = ValueNotifier<ThemeMode>(
    ThemeMode.light,
  );

  static Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString(key);

    switch (savedTheme) {
      case 'dark':
        themeMode.value = ThemeMode.dark;
        break;

      case 'system':
        themeMode.value = ThemeMode.system;
        break;

      default:
        themeMode.value = ThemeMode.light;
    }
  }

  static Future<void> setTheme(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();

    final success = await prefs.setString(key, mode.name);

    if (!success) {
      throw Exception('Impossible de sauvegarder le theme.');
    }

    themeMode.value = mode;
  }

  static Future<void> lightMode() async {
    await setTheme(ThemeMode.light);
  }

  static Future<void> darkMode() async {
    await setTheme(ThemeMode.dark);
  }

  static Future<void> systemMode() async {
    await setTheme(ThemeMode.system);
  }

  static Future<void> toggleTheme(Brightness brightness) async {
    await setTheme(
      brightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark,
    );
  }
}
