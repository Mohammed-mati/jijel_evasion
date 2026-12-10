import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  static const List<IconData> icons = [
    Icons.home_rounded,
    Icons.beach_access_rounded,
    Icons.favorite_rounded,
    Icons.calendar_month_rounded,
  ];

  static const List<String> labels = [
    'Accueil',
    'Plages',
    'Favoris',
    'Escapades',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      top: false,

      child: Center(
        heightFactor: 1,

        child: Container(
          constraints: const BoxConstraints(maxWidth: 650),

          margin: const EdgeInsets.fromLTRB(12, 8, 12, 12),

          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),

          decoration: BoxDecoration(
            color: isDark ? AppTheme.darkCard : Colors.white,

            borderRadius: BorderRadius.circular(30),

            border: Border.all(
              color: AppTheme.turquoise.withValues(alpha: 0.12),
            ),

            boxShadow: AppTheme.premiumShadow,
          ),

          child: Row(
            children: List.generate(
              icons.length,
              (index) => Expanded(child: construireElement(index, isDark)),
            ),
          ),
        ),
      ),
    );
  }

  Widget construireElement(int index, bool isDark) {
    final actif = selectedIndex == index;

    return Semantics(
      button: true,
      selected: actif,
      label: labels[index],

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius: BorderRadius.circular(22),

          onTap: () {
            onTap(index);
          },

          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,

            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),

            decoration: BoxDecoration(
              gradient: actif ? AppTheme.turquoiseGradient : null,

              borderRadius: BorderRadius.circular(22),

              boxShadow: actif ? AppTheme.turquoiseShadow : [],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                AnimatedScale(
                  scale: actif ? 1.15 : 1,
                  duration: const Duration(milliseconds: 250),

                  child: Icon(
                    icons[index],

                    color: actif
                        ? Colors.white
                        : isDark
                        ? Colors.white60
                        : AppTheme.textSecondary,

                    size: 25,
                  ),
                ),

                const SizedBox(height: 7),

                FittedBox(
                  fit: BoxFit.scaleDown,

                  child: Text(
                    labels[index],

                    style: TextStyle(
                      fontSize: 11,

                      fontWeight: actif ? FontWeight.bold : FontWeight.w500,

                      color: actif
                          ? Colors.white
                          : isDark
                          ? Colors.white60
                          : AppTheme.textSecondary,
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),

                  width: actif ? 18 : 0,
                  height: 3,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
