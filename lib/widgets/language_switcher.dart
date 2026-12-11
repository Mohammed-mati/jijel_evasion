import 'package:flutter/material.dart';

import '../services/language_service.dart';
import '../l10n/app_translations.dart';
import '../theme/app_theme.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.locale,

      builder: (context, locale, child) {
        return PopupMenuButton<String>(
          tooltip: context.tr('language'),

          initialValue: locale.languageCode,

          elevation: 10,

          offset: const Offset(0, 55),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          onSelected: (language) async {
            try {
              await LanguageService.setLanguage(language);
            } catch (_) {
              if (!context.mounted) return;

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Language error')));
            }
          },

          icon: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),

            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkCard : AppTheme.lightTurquoise,

              borderRadius: BorderRadius.circular(16),
            ),

            child: Row(
              mainAxisSize: MainAxisSize.min,

              children: [
                Icon(
                  Icons.language_rounded,
                  color: isDark ? AppTheme.turquoise : AppTheme.secondary,
                  size: 22,
                ),

                const SizedBox(width: 6),

                Text(
                  locale.languageCode.toUpperCase(),

                  style: TextStyle(
                    color: isDark ? Colors.white : AppTheme.primary,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          itemBuilder: (context) => [
            const PopupMenuItem<String>(
              value: 'fr',
              child: Row(
                children: [
                  Text('🇫🇷', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 12),
                  Text('Français'),
                ],
              ),
            ),

            const PopupMenuItem<String>(
              value: 'ar',
              child: Row(
                children: [
                  Text('🇩🇿', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 12),
                  Text('العربية'),
                ],
              ),
            ),

            const PopupMenuItem<String>(
              value: 'en',
              child: Row(
                children: [
                  Text('🇬🇧', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 12),
                  Text('English'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
