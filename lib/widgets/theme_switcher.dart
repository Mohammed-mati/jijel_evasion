import 'package:flutter/material.dart';

import '../services/theme_service.dart';
import '../theme/app_theme.dart';

class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeService.themeMode,

      builder: (context, mode, child) {
        return PopupMenuButton<ThemeMode>(
          tooltip: 'Changer le theme',
          initialValue: mode,
          elevation: 10,

          offset: const Offset(0, 55),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          onSelected: (value) async {
            try {
              await ThemeService.setTheme(value);
            } catch (_) {
              if (!context.mounted) return;

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Impossible de sauvegarder le theme.'),
                ),
              );
            }
          },

          icon: AnimatedContainer(
            duration: const Duration(milliseconds: 300),

            width: 45,
            height: 45,

            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkCard : AppTheme.lightTurquoise,

              borderRadius: BorderRadius.circular(16),
            ),

            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),

              child: Icon(
                isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,

                key: ValueKey(isDark),

                color: isDark ? AppTheme.gold : AppTheme.secondary,
              ),
            ),
          ),

          itemBuilder: (context) => [
            const PopupMenuItem<ThemeMode>(
              value: ThemeMode.light,

              child: Row(
                children: [
                  Icon(Icons.light_mode_rounded, color: Colors.orange),

                  SizedBox(width: 12),

                  Text('Mode clair'),
                ],
              ),
            ),

            const PopupMenuItem<ThemeMode>(
              value: ThemeMode.dark,

              child: Row(
                children: [
                  Icon(Icons.dark_mode_rounded, color: AppTheme.azure),

                  SizedBox(width: 12),

                  Text('Mode sombre'),
                ],
              ),
            ),

            const PopupMenuItem<ThemeMode>(
              value: ThemeMode.system,

              child: Row(
                children: [
                  Icon(
                    Icons.settings_brightness_rounded,
                    color: AppTheme.turquoise,
                  ),

                  SizedBox(width: 12),

                  Text('Mode systeme'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
