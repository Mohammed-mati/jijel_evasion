import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/home_page.dart';
import 'screens/login_page.dart';
import 'services/favorites_service.dart';
import 'services/auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FavoritesService.loadFavorites();

  final bool connecte =
      await AuthService().isLoggedIn();

  runApp(
    MyApp(connecte: connecte),
  );
}

class MyApp extends StatelessWidget {
  final bool connecte;

  const MyApp({
    super.key,
    this.connecte = false,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jijel Évasion',
      theme: AppTheme.theme,
      home: connecte
          ? const HomePage()
          : const LoginPage(),
    );
  }
}