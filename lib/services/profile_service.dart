import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class ProfileService {
  static const String key = 'user_profile';

  Future<UserProfile> getProfile() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(key);

    if (data == null) {
      return const UserProfile(
        nom: '',
        prenom: '',
        email: '',
        telephone: '',
      );
    }

    return UserProfile.fromJson(jsonDecode(data));
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();

    final success = await prefs.setString(
      key,
      jsonEncode(profile.toJson()),
    );

    if (!success) {
      throw Exception('Impossible de sauvegarder le profil.');
    }
  }
}