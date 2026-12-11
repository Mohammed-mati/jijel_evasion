import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/rating.dart';

class RatingService {
  static const String key = 'destination_ratings';

  Future<List<Rating>> getRatings() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(key);

    if (data == null) {
      return [];
    }

    final List<dynamic> liste = jsonDecode(data);

    return liste.map((element) {
      return Rating.fromJson(Map<String, dynamic>.from(element));
    }).toList();
  }

  Future<void> saveRatings(List<Rating> ratings) async {
    final prefs = await SharedPreferences.getInstance();

    final data = jsonEncode(ratings.map((rating) => rating.toJson()).toList());

    final success = await prefs.setString(key, data);

    if (!success) {
      throw Exception('Erreur de sauvegarde');
    }
  }

  Future<void> addRating(Rating rating) async {
    final ratings = await getRatings();

    ratings.removeWhere((element) => element.destination == rating.destination);

    ratings.add(rating);

    await saveRatings(ratings);
  }

  Future<void> deleteRating(String destination) async {
    final ratings = await getRatings();

    ratings.removeWhere((element) => element.destination == destination);

    await saveRatings(ratings);
  }

  Future<Rating?> getRating(String destination) async {
    final ratings = await getRatings();

    for (final rating in ratings) {
      if (rating.destination == destination) {
        return rating;
      }
    }

    return null;
  }
}
