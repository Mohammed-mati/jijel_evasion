import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/beach.dart';

class FavoritesService {
  static final ValueNotifier<List<String>> favorites =
      ValueNotifier<List<String>>([]);

  static Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    favorites.value =
        prefs.getStringList('favorites') ?? [];
  }

  static bool isFavorite(Beach beach) {
    return favorites.value.contains(beach.name);
  }

  static Future<void> toggleFavorite(Beach beach) async {
    final List<String> items = [...favorites.value];

    if (items.contains(beach.name)) {
      items.remove(beach.name);
    } else {
      items.add(beach.name);
    }

    favorites.value = items;

    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList('favorites', items);
  }

  static Future<void> removeFavorite(Beach beach) async {
    final List<String> items = [...favorites.value];

    items.remove(beach.name);

    favorites.value = items;

    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList('favorites', items);
  }
}