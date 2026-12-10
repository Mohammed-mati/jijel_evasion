import 'package:flutter/material.dart';

class AppTheme {
  // COULEURS PRINCIPALES

  static const Color primary = Color(0xFF0B1F3A);
  static const Color secondary = Color(0xFF008F83);
  static const Color background = Color(0xFFF5F7FA);
  static const Color lightTurquoise = Color(0xFFE0F7F4);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color danger = Color(0xFFEF4444);

  // COULEURS PREMIUM

  static const Color turquoise = Color(0xFF00BFA6);
  static const Color ocean = Color(0xFF0B1F3A);
  static const Color azure = Color(0xFF38BDF8);
  static const Color gold = Color(0xFFF4D6A0);
  static const Color white = Colors.white;
  static const Color darkBackground = Color(0xFF081221);
  static const Color darkCard = Color(0xFF14263D);

  // DEGRADES

  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0B1F3A), Color(0xFF075985), Color(0xFF008F83)],
  );

  static const LinearGradient turquoiseGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF008F83), Color(0xFF00BFA6)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF4D6A0), Color(0xFFE8B86D)],
  );

  // OMBRES PREMIUM

  static List<BoxShadow> get premiumShadow => [
    BoxShadow(
      color: primary.withValues(alpha: 0.12),
      blurRadius: 30,
      offset: const Offset(0, 12),
    ),
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.04),
      blurRadius: 10,
      offset: const Offset(0, 3),
    ),
  ];

  static List<BoxShadow> get turquoiseShadow => [
    BoxShadow(
      color: turquoise.withValues(alpha: 0.25),
      blurRadius: 25,
      offset: const Offset(0, 8),
    ),
  ];

  // THEME CLAIR

  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: background,

    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      secondary: secondary,
      tertiary: gold,
      surface: white,
      error: danger,
    ),

    // APP BAR
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      foregroundColor: primary,
      elevation: 0,
      centerTitle: false,
      surfaceTintColor: Colors.transparent,

      titleTextStyle: TextStyle(
        color: primary,
        fontSize: 23,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      ),

      iconTheme: IconThemeData(color: primary),
    ),

    // TYPOGRAPHIE
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: primary,
        fontSize: 34,
        fontWeight: FontWeight.bold,
        letterSpacing: -1,
      ),

      headlineMedium: TextStyle(
        color: primary,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),

      titleLarge: TextStyle(
        color: primary,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),

      titleMedium: TextStyle(
        color: primary,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),

      bodyLarge: TextStyle(color: primary, fontSize: 16, height: 1.5),

      bodyMedium: TextStyle(color: textSecondary, fontSize: 14, height: 1.5),
    ),

    // BOUTONS PRINCIPAUX
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: white,
        elevation: 3,

        shadowColor: primary.withValues(alpha: 0.30),

        minimumSize: const Size(0, 50),

        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.2,
        ),
      ),
    ),

    // BOUTONS SECONDAIRES
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: secondary,

        side: const BorderSide(color: secondary, width: 1.3),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),

        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),

    // BOUTONS TEXTE
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: secondary,

        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),

    // CHAMPS DE SAISIE
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: background,
      prefixIconColor: secondary,

      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),

      hintStyle: const TextStyle(color: textSecondary, fontSize: 14),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: secondary, width: 2),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: danger),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: danger, width: 2),
      ),
    ),

    // BARRE DE NAVIGATION
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: white,
      selectedItemColor: secondary,
      unselectedItemColor: textSecondary,

      type: BottomNavigationBarType.fixed,
      elevation: 12,

      selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),

      unselectedLabelStyle: TextStyle(fontSize: 12),

      selectedIconTheme: IconThemeData(size: 28),

      unselectedIconTheme: IconThemeData(size: 24),

      showUnselectedLabels: true,
    ),

    // NOTIFICATIONS
    snackBarTheme: SnackBarThemeData(
      backgroundColor: primary,
      behavior: SnackBarBehavior.floating,
      elevation: 8,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),

      contentTextStyle: const TextStyle(color: white, fontSize: 14),
    ),

    // BOUTON FLOTTANT
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: secondary,
      foregroundColor: white,
      elevation: 6,
    ),

    // SEPARATEURS
    dividerTheme: const DividerThemeData(
      color: Color(0xFFE2E8F0),
      thickness: 1,
      space: 20,
    ),
  );

  // THEME SOMBRE

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBackground,

    colorScheme: ColorScheme.fromSeed(
      seedColor: turquoise,
      brightness: Brightness.dark,
      primary: turquoise,
      secondary: azure,
      surface: darkCard,
      error: danger,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: darkBackground,
      foregroundColor: white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: secondary,
        foregroundColor: white,

        minimumSize: const Size(0, 50),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkCard,
      prefixIconColor: turquoise,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: turquoise, width: 2),
      ),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: darkCard,
      selectedItemColor: turquoise,
      unselectedItemColor: Color(0xFF94A3B8),
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
    ),
  );
}
