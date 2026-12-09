import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF1E3585);
  static const Color secondary = Color(0xFF008F83);
  static const Color background = Color(0xFFF3F5F7);
  static const Color lightTurquoise = Color(0xFFE4F6F3);
  static const Color textSecondary = Color(0xFF64748B);

  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      secondary: secondary,
    ),
  );
}