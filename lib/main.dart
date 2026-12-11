import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'theme/app_theme.dart';
import 'screens/splash_page.dart';

import 'services/favorites_service.dart';
import 'services/theme_service.dart';
import 'services/language_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FavoritesService.loadFavorites();
  await ThemeService.loadTheme();
  await LanguageService.loadLanguage();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeService.themeMode,

      builder: (context, mode, child) {
        return ValueListenableBuilder<Locale>(
          valueListenable: LanguageService.locale,

          builder: (context, locale, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,

              title: 'Jijel Évasion',

              theme: AppTheme.theme,

              darkTheme: AppTheme.darkTheme,

              themeMode: mode,

              themeAnimationDuration: const Duration(milliseconds: 400),

              themeAnimationCurve: Curves.easeInOut,

              locale: locale,

              supportedLocales: const [
                Locale('fr'),
                Locale('ar'),
                Locale('en'),
              ],

              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],

              home: const SplashPage(),
            );
          },
        );
      },
    );
  }
}
