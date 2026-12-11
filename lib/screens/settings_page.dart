import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../services/theme_service.dart';
import '../services/language_service.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String traduction(String fr, String ar, String en) {
    final langue = LanguageService.locale.value.languageCode;

    if (langue == 'ar') return ar;
    if (langue == 'en') return en;

    return fr;
  }

  Future<void> changerTheme(ThemeMode mode) async {
    try {
      await ThemeService.setTheme(mode);
    } catch (_) {
      afficherErreur();
    }
  }

  Future<void> changerLangue(String langue) async {
    try {
      await LanguageService.setLanguage(langue);
    } catch (_) {
      afficherErreur();
    }
  }

  void afficherErreur() {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          traduction(
            'Impossible de sauvegarder.',
            'تعذر الحفظ.',
            'Unable to save.',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(traduction('Paramètres', 'الإعدادات', 'Settings')),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(22),

        children: [
          Container(
            padding: const EdgeInsets.all(30),

            decoration: BoxDecoration(
              gradient: AppTheme.premiumGradient,
              borderRadius: BorderRadius.circular(30),
              boxShadow: AppTheme.premiumShadow,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Icon(
                  Icons.settings_rounded,
                  color: AppTheme.gold,
                  size: 45,
                ),

                const SizedBox(height: 15),

                Text(
                  traduction(
                    'Personnalisez votre expérience',
                    'خصص تجربتك',
                    'Customize your experience',
                  ),

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  traduction(
                    'Configurez Jijel Évasion selon vos préférences.',
                    'اضبط التطبيق حسب تفضيلاتك.',
                    'Configure Jijel Évasion to your preferences.',
                  ),

                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          titreSection(traduction('Apparence', 'المظهر', 'Appearance')),

          carteParametres(
            ValueListenableBuilder<ThemeMode>(
              valueListenable: ThemeService.themeMode,

              builder: (context, mode, child) {
                return Column(
                  children: [
                    optionTheme(
                      Icons.light_mode_rounded,
                      traduction('Mode clair', 'الوضع الفاتح', 'Light mode'),
                      ThemeMode.light,
                      mode,
                    ),

                    const Divider(height: 1),

                    optionTheme(
                      Icons.dark_mode_rounded,
                      traduction('Mode sombre', 'الوضع الداكن', 'Dark mode'),
                      ThemeMode.dark,
                      mode,
                    ),

                    const Divider(height: 1),

                    optionTheme(
                      Icons.settings_brightness_rounded,
                      traduction('Mode système', 'وضع النظام', 'System mode'),
                      ThemeMode.system,
                      mode,
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 30),

          titreSection(traduction('Langue', 'اللغة', 'Language')),

          carteParametres(
            ValueListenableBuilder<Locale>(
              valueListenable: LanguageService.locale,

              builder: (context, locale, child) {
                return Column(
                  children: [
                    optionLangue('🇫🇷', 'Français', 'fr', locale.languageCode),

                    const Divider(height: 1),

                    optionLangue('🇩🇿', 'العربية', 'ar', locale.languageCode),

                    const Divider(height: 1),

                    optionLangue('🇬🇧', 'English', 'en', locale.languageCode),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 30),

          titreSection(traduction('À propos', 'حول التطبيق', 'About')),

          carteParametres(
            Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.info_outline_rounded,
                    color: AppTheme.turquoise,
                  ),

                  title: Text(
                    traduction(
                      'Nom de l’application',
                      'اسم التطبيق',
                      'Application name',
                    ),
                  ),

                  subtitle: const Text('Jijel Évasion'),
                ),

                const Divider(height: 1),

                ListTile(
                  leading: const Icon(
                    Icons.verified_rounded,
                    color: AppTheme.turquoise,
                  ),

                  title: Text(traduction('Version', 'الإصدار', 'Version')),

                  subtitle: const Text('2.1 Premium'),
                ),

                const Divider(height: 1),

                ListTile(
                  leading: const Icon(
                    Icons.code_rounded,
                    color: AppTheme.turquoise,
                  ),

                  title: Text(traduction('Développeur', 'المطور', 'Developer')),

                  subtitle: const Text('Mohammed Mati'),
                ),

                const Divider(height: 1),

                ListTile(
                  leading: const Icon(
                    Icons.school_rounded,
                    color: AppTheme.turquoise,
                  ),

                  title: Text(
                    traduction(
                      'Établissement',
                      'المؤسسة التعليمية',
                      'Institution',
                    ),
                  ),

                  subtitle: const Text('Collège Boréal'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 35),

          Center(
            child: Text(
              'JIJEL ÉVASION • PREMIUM',

              style: TextStyle(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget titreSection(String titre) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: Text(
        titre,

        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
          fontSize: 23,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget carteParametres(Widget child) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(24),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: child,
    );
  }

  Widget optionTheme(
    IconData icon,
    String titre,
    ThemeMode valeur,
    ThemeMode selection,
  ) {
    final actif = valeur == selection;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),

      leading: Icon(icon, color: AppTheme.turquoise),

      title: Text(titre),

      trailing: Icon(
        actif ? Icons.check_circle_rounded : Icons.circle_outlined,

        color: actif
            ? AppTheme.turquoise
            : Theme.of(context).colorScheme.outline,
      ),

      onTap: () => changerTheme(valeur),
    );
  }

  Widget optionLangue(
    String drapeau,
    String titre,
    String valeur,
    String selection,
  ) {
    final actif = valeur == selection;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),

      leading: Text(drapeau, style: const TextStyle(fontSize: 28)),

      title: Text(titre),

      trailing: Icon(
        actif ? Icons.check_circle_rounded : Icons.circle_outlined,

        color: actif
            ? AppTheme.turquoise
            : Theme.of(context).colorScheme.outline,
      ),

      onTap: () => changerLangue(valeur),
    );
  }
}
