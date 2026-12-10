import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_account.dart';
import '../models/user_profile.dart';
import 'profile_service.dart';

class AuthService {
  static const String accountKey = 'user_account';
  static const String sessionKey = 'user_session';

  String genererSalt() {
    final random = Random.secure();

    return base64UrlEncode(
      List<int>.generate(
        32,
        (_) => random.nextInt(256),
      ),
    );
  }

  String hashPassword(String password, String salt) {
    return sha256
        .convert(utf8.encode('$salt:$password'))
        .toString();
  }

  Future<UserAccount?> getAccount() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(accountKey);

    if (data == null) {
      return null;
    }

    return UserAccount.fromJson(jsonDecode(data));
  }

  // INSCRIPTION
  Future<void> register({
    required String nomComplet,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final ancienCompte = await getAccount();

    if (ancienCompte != null) {
      throw Exception(
        'Un compte existe déjà sur cet appareil.',
      );
    }

    final salt = genererSalt();

    final account = UserAccount(
      nomComplet: nomComplet.trim(),
      email: email.trim().toLowerCase(),
      passwordHash: hashPassword(password, salt),
      salt: salt,
    );

    final parties = nomComplet.trim().split(RegExp(r'\s+'));

    final prenom = parties.first;

    final nom = parties.length > 1
        ? parties.skip(1).join(' ')
        : '';

    await ProfileService().saveProfile(
      UserProfile(
        nom: nom,
        prenom: prenom,
        email: account.email,
        telephone: '',
      ),
    );

    final success = await prefs.setString(
      accountKey,
      jsonEncode(account.toJson()),
    );

    if (!success) {
      throw Exception(
        'Impossible de créer le compte.',
      );
    }
  }

  // CONNEXION
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final account = await getAccount();

    if (account == null) {
      return false;
    }

    final emailValide =
        account.email == email.trim().toLowerCase();

    final passwordValide =
        account.passwordHash ==
            hashPassword(password, account.salt);

    if (emailValide && passwordValide) {
      return await prefs.setBool(sessionKey, true);
    }

    return false;
  }

  // VERIFICATION DE SESSION
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();

    final account = await getAccount();

    return account != null &&
        (prefs.getBool(sessionKey) ?? false);
  }

  // DECONNEXION
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(sessionKey);
  }
}