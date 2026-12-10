import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/splash_page.dart';
import 'services/favorites_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FavoritesService.loadFavorites();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Jijel Évasion',

      theme: AppTheme.theme,

      darkTheme: AppTheme.darkTheme,

      themeMode: ThemeMode.light,

      home: const SplashPage(),
    );
  }
}
