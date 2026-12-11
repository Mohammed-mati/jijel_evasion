import 'google_maps_page.dart';
import 'share_page.dart';
import 'ratings_page.dart';
import 'gallery_page.dart';
import 'tourist_sites_page.dart';
import 'settings_page.dart';
import 'weather_page.dart';
import 'map_page.dart';
import '../l10n/app_translations.dart';
import '../widgets/language_switcher.dart';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../models/beach.dart';

import '../services/favorites_service.dart';
import '../services/escapade_service.dart';
import '../services/profile_service.dart';

import '../widgets/custom_bottom_nav.dart';
import '../widgets/theme_switcher.dart';

import 'beaches_page.dart';
import 'beach_details_page.dart';
import 'favorites_page.dart';
import 'escapades_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color get titleColor => Theme.of(context).colorScheme.onSurface;
  Color get mutedColor => Theme.of(context).colorScheme.onSurfaceVariant;
  Color get surfaceColor => Theme.of(context).colorScheme.surface;

  String local(String fr, String ar, String en) {
    switch (Localizations.localeOf(context).languageCode) {
      case 'ar':
        return ar;
      case 'en':
        return en;
      default:
        return fr;
    }
  }

  int selectedIndex = 0;

  bool menuReduit = false;

  String prenom = '';

  int nombreEscapades = 0;

  bool chargement = true;
  bool erreurDonnees = false;

  List<String> get titres => [
    context.tr('dashboard'),
    context.tr('explore'),
    context.tr('favorites'),
    context.tr('escapades'),
  ];

  final List<IconData> icones = [
    Icons.dashboard_rounded,
    Icons.explore_rounded,
    Icons.favorite_rounded,
    Icons.calendar_month_rounded,
  ];

  @override
  void initState() {
    super.initState();
    chargerDonnees();
  }

  // CHARGEMENT DES DONNEES

  Future<void> chargerDonnees() async {
    try {
      final profil = await ProfileService().getProfile();

      final escapades = await EscapadeService().getEscapades();

      if (!mounted) return;

      setState(() {
        prenom = profil.prenom;
        nombreEscapades = escapades.length;
        chargement = false;
        erreurDonnees = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        chargement = false;
        erreurDonnees = true;
      });
    }
  }

  // NAVIGATION

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });

    if (index == 0) {
      chargerDonnees();
    }
  }

  Future<void> ouvrirProfil() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilePage()),
    );

    if (!mounted) return;

    await chargerDonnees();
  }

  void ouvrirPlage(Beach beach) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BeachDetailsPage(beach: beach)),
    );
  }

  // STRUCTURE PRINCIPALE

  @override
  Widget build(BuildContext context) {
    final desktop = MediaQuery.sizeOf(context).width >= 1000;

    final pages = [
      accueil(),
      const BeachesPage(),
      const FavoritesPage(),
      const EscapadesPage(),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: Row(
          children: [
            if (desktop) construireSidebar(),

            Expanded(
              child: Column(
                children: [
                  if (selectedIndex != 3) construireHeader(desktop),

                  Expanded(
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey(selectedIndex),

                      tween: Tween<double>(begin: 0, end: 1),

                      duration: const Duration(milliseconds: 350),

                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,

                          child: Transform.translate(
                            offset: Offset(0, 10 * (1 - value)),
                            child: child,
                          ),
                        );
                      },

                      child: pages[selectedIndex],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: desktop
          ? null
          : CustomBottomNav(selectedIndex: selectedIndex, onTap: changePage),
    );
  }

  // ========================================
  // MENU LATERAL RESPONSIVE
  // ========================================

  Widget construireSidebar() {
    return Container(
      width: menuReduit ? 88 : 250,

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,

          colors: [Color(0xFF0B1F3A), Color(0xFF081221)],
        ),
      ),

      child: Column(
        children: [
          const SizedBox(height: 20),

          // BOUTON REDUIRE LE MENU
          Align(
            alignment: Alignment.center,

            child: IconButton(
              tooltip: menuReduit
                  ? local('Agrandir le menu', 'توسيع القائمة', 'Expand menu')
                  : local('Réduire le menu', 'طي القائمة', 'Collapse menu'),

              onPressed: () {
                setState(() {
                  menuReduit = !menuReduit;
                });
              },

              icon: Icon(
                menuReduit ? Icons.menu_open_rounded : Icons.menu_rounded,

                color: Colors.white70,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // MENU DEFILABLE
          // CORRECTION DU BOTTOM OVERFLOW
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 20),

              child: Column(
                children: [
                  Container(
                    width: menuReduit ? 48 : 70,
                    height: menuReduit ? 48 : 70,

                    decoration: BoxDecoration(
                      gradient: AppTheme.turquoiseGradient,

                      borderRadius: BorderRadius.circular(22),

                      boxShadow: AppTheme.turquoiseShadow,
                    ),

                    child: Icon(
                      Icons.anchor_rounded,
                      color: Colors.white,
                      size: menuReduit ? 28 : 38,
                    ),
                  ),

                  if (!menuReduit) ...[
                    const SizedBox(height: 18),

                    const Text(
                      'JIJEL ÉVASION',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      local(
                        'TRAVEL & DISCOVERY',
                        'السفر والاكتشاف',
                        'TRAVEL & DISCOVERY',
                      ),

                      style: TextStyle(
                        color: AppTheme.gold,
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                  ],

                  const SizedBox(height: 35),

                  if (!menuReduit)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),

                      child: Align(
                        alignment: AlignmentDirectional.centerStart,

                        child: Text(
                          context.tr('main_menu'),

                          style: TextStyle(
                            color: Colors.white38,
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 12),

                  ...List.generate(
                    titres.length,
                    (index) => sidebarItem(index),
                  ),

                  const Padding(
                    padding: EdgeInsets.all(15),

                    child: Divider(color: Colors.white12),
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.map_rounded,
                      color: AppTheme.turquoise,
                    ),
                    title: menuReduit
                        ? null
                        : const Text(
                            'Carte touristique',
                            style: TextStyle(color: Colors.white70),
                          ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MapPage()),
                      );
                    },
                  ),
                  Tooltip(
                    message: 'Meteo de Jijel',
                    child: ListTile(
                      leading: const Icon(
                        Icons.wb_sunny_rounded,
                        color: AppTheme.gold,
                      ),
                      title: menuReduit
                          ? null
                          : const Text(
                              'Météo de Jijel',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white70),
                            ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const WeatherPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  Tooltip(
                    message: 'Paramètres',
                    child: ListTile(
                      leading: const Icon(
                        Icons.settings_rounded,
                        color: AppTheme.turquoise,
                      ),
                      title: menuReduit
                          ? null
                          : Text(
                              context.tr('settings'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white70),
                            ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  Tooltip(
                    message: 'Sites touristiques',
                    child: ListTile(
                      leading: const Icon(
                        Icons.landscape_rounded,
                        color: AppTheme.gold,
                      ),
                      title: menuReduit
                          ? null
                          : const Text(
                              'Sites touristiques',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white70),
                            ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TouristSitesPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  Tooltip(
                    message: 'Galerie photos',
                    child: ListTile(
                      leading: const Icon(
                        Icons.photo_library_rounded,
                        color: AppTheme.gold,
                      ),
                      title: menuReduit
                          ? null
                          : const Text(
                              'Galerie photos',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white70),
                            ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const GalleryPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  Tooltip(
                    message: 'Mes évaluations',
                    child: ListTile(
                      leading: const Icon(
                        Icons.star_rounded,
                        color: AppTheme.gold,
                      ),
                      title: menuReduit
                          ? null
                          : const Text(
                              'Mes évaluations',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white70),
                            ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RatingsPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  Tooltip(
                    message: 'Partager une destination',
                    child: ListTile(
                      leading: const Icon(
                        Icons.share_rounded,
                        color: AppTheme.gold,
                      ),
                      title: menuReduit
                          ? null
                          : const Text(
                              'Partager',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white70),
                            ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SharePage()),
                        );
                      },
                    ),
                  ),
                  Tooltip(
                    message: 'Google Maps & GPS',
                    child: ListTile(
                      leading: const Icon(
                        Icons.navigation_rounded,
                        color: AppTheme.gold,
                      ),
                      title: menuReduit
                          ? null
                          : const Text(
                              'Google Maps & GPS',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white70),
                            ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const GoogleMapsPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  Tooltip(
                    message: context.tr('profile'),

                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),

                      child: Material(
                        color: Colors.transparent,

                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),

                          onTap: ouvrirProfil,

                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 15,
                            ),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                final afficherTexte =
                                    !menuReduit && constraints.maxWidth >= 120;

                                return Row(
                                  mainAxisAlignment: afficherTexte
                                      ? MainAxisAlignment.start
                                      : MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.person_outline_rounded,
                                      color: Colors.white70,
                                      size: 22,
                                    ),
                                    if (afficherTexte) ...[
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          context.tr('profile'),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.white70,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  if (!menuReduit)
                    Container(
                      margin: const EdgeInsets.all(20),
                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),

                        borderRadius: BorderRadius.circular(22),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Icon(
                            Icons.waves_rounded,
                            color: AppTheme.turquoise,
                            size: 30,
                          ),

                          SizedBox(height: 12),

                          Text(
                            local(
                              'Évadez-vous !',
                              'انطلق في رحلة!',
                              'Get away!',
                            ),

                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            local(
                              'Découvrez les trésors du littoral algérien.',
                              'اكتشف كنوز الساحل الجزائري.',
                              'Discover the treasures of the Algerian coast.',
                            ),

                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),

          // VERSION FIXEE EN BAS
          Padding(
            padding: const EdgeInsets.all(12),

            child: Text(
              menuReduit ? '2.1' : 'VERSION 2.1 • PREMIUM',

              style: const TextStyle(
                color: Colors.white38,
                fontSize: 9,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget sidebarItem(int index) {
    final actif = selectedIndex == index;

    return Tooltip(
      message: titres[index],

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),

        child: Material(
          color: Colors.transparent,

          child: InkWell(
            borderRadius: BorderRadius.circular(16),

            onTap: () => changePage(index),

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),

              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 17),

              decoration: BoxDecoration(
                gradient: actif ? AppTheme.turquoiseGradient : null,

                borderRadius: BorderRadius.circular(16),

                boxShadow: actif ? AppTheme.turquoiseShadow : [],
              ),

              child: Row(
                mainAxisAlignment: menuReduit
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,

                children: [
                  Icon(
                    icones[index],

                    color: actif ? Colors.white : Colors.white60,

                    size: 23,
                  ),

                  if (!menuReduit) ...[
                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        titres[index],

                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: TextStyle(
                          color: actif ? Colors.white : Colors.white60,

                          fontSize: 13,

                          fontWeight: actif ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ========================================
  // HEADER
  // ========================================

  Widget construireHeader(bool desktop) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: desktop ? 28 : 12,
        vertical: 14,
      ),

      decoration: BoxDecoration(
        color: surfaceColor,

        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),

      child: Row(
        children: [
          if (!desktop && MediaQuery.sizeOf(context).width >= 420) ...[
            const CircleAvatar(
              backgroundColor: AppTheme.primary,

              child: Icon(Icons.anchor_rounded, color: Colors.white),
            ),

            const SizedBox(width: 10),
          ],

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  desktop ? titres[selectedIndex] : 'Jijel Évasion',

                  style: TextStyle(
                    color: titleColor,
                    fontSize: desktop ? 23 : 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  local(
                    'Votre aventure méditerranéenne',
                    'مغامرتك المتوسطية',
                    'Your Mediterranean adventure',
                  ),

                  style: TextStyle(color: mutedColor, fontSize: 11),
                ),
              ],
            ),
          ),

          const LanguageSwitcher(),
          const SizedBox(width: 8),
          const ThemeSwitcher(),
          const SizedBox(width: 8),
          if (desktop)
            IconButton(
              tooltip: context.tr('refresh'),
              onPressed: chargerDonnees,

              icon: const Icon(
                Icons.refresh_rounded,
                color: AppTheme.secondary,
              ),
            ),

          if (desktop && MediaQuery.sizeOf(context).width >= 1250) ...[
            const Icon(Icons.location_on_outlined, color: AppTheme.secondary),

            const SizedBox(width: 5),

            Text(context.tr('location'), style: TextStyle(color: mutedColor)),

            const SizedBox(width: 20),
          ],

          IconButton(
            tooltip: context.tr('profile'),
            onPressed: ouvrirProfil,

            icon: CircleAvatar(
              backgroundColor: AppTheme.lightTurquoise,

              child: prenom.trim().isEmpty
                  ? const Icon(Icons.person_rounded, color: AppTheme.secondary)
                  : Text(
                      prenom.trim()[0].toUpperCase(),

                      style: const TextStyle(
                        color: AppTheme.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // ========================================
  // ACCUEIL
  // ========================================

  Widget accueil() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),

      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1500),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                prenom.trim().isEmpty
                    ? context.tr('welcome')
                    : "${context.tr('hello')} $prenom ! 👋",

                style: TextStyle(
                  color: titleColor,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                context.tr('adventure'),

                style: TextStyle(color: mutedColor, fontSize: 15),
              ),

              if (erreurDonnees)
                Padding(
                  padding: EdgeInsets.only(top: 12),

                  child: Text(
                    local(
                      'Certaines données sont indisponibles. Utilisez le bouton Actualiser.',
                      'بعض البيانات غير متاحة. استخدم زر التحديث.',
                      'Some data is unavailable. Use the refresh button.',
                    ),

                    style: TextStyle(color: AppTheme.danger),
                  ),
                ),

              const SizedBox(height: 24),

              construireHero(),

              const SizedBox(height: 25),

              construireStatistiques(),

              const SizedBox(height: 32),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.tr('discover_destinations'),

                      style: TextStyle(
                        fontSize: 24,
                        color: titleColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: () => changePage(1),

                    child: Text(context.tr('see_all')),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Text(
                local(
                  'Explorez les plus belles plages de Jijel.',
                  'استكشف أجمل شواطئ جيجل.',
                  'Explore the most beautiful beaches of Jijel.',
                ),

                style: TextStyle(color: mutedColor),
              ),

              const SizedBox(height: 20),

              construireDestinations(),

              const SizedBox(height: 30),

              construireInvitation(),

              const SizedBox(height: 25),

              Center(
                child: Text(
                  'JIJEL ÉVASION • PREMIUM EDITION',

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: mutedColor,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ========================================
  // BANNIERE PANORAMIQUE
  // ========================================

  Widget construireHero() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final large = constraints.maxWidth >= 700;

        return Container(
          constraints: BoxConstraints(minHeight: large ? 340 : 380),

          width: double.infinity,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: AppTheme.premiumShadow,
          ),

          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),

            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/jijel.jpg',
                    fit: BoxFit.cover,

                    errorBuilder: (_, _, _) {
                      return const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: AppTheme.premiumGradient,
                        ),
                      );
                    },
                  ),
                ),

                const Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: AlignmentDirectional.centerStart,
                        end: AlignmentDirectional.centerEnd,

                        colors: [
                          Color(0xF20B1F3A),
                          Color(0x990B1F3A),
                          Color(0x330B1F3A),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(large ? 35 : 22),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),

                        decoration: BoxDecoration(
                          color: AppTheme.gold,

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Text(
                          local(
                            'DESTINATION MÉDITERRANÉE',
                            'وجهة متوسطية',
                            'MEDITERRANEAN DESTINATION',
                          ),

                          style: TextStyle(
                            color: AppTheme.primary,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      Text(
                        context.tr('discover'),

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: large ? 48 : 34,
                          fontWeight: FontWeight.w900,
                          height: 1.1,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        context.tr('nature'),

                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),

                      const SizedBox(height: 25),

                      ElevatedButton.icon(
                        onPressed: () => changePage(1),

                        icon: const Icon(Icons.explore_rounded),

                        label: Text(context.tr('explore_now')),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.secondary,

                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ========================================
  // STATISTIQUES REELLES
  // ========================================

  Widget construireStatistiques() {
    return ValueListenableBuilder<List<String>>(
      valueListenable: FavoritesService.favorites,

      builder: (context, favorites, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 850
                ? 4
                : constraints.maxWidth >= 320
                ? 2
                : 1;

            const spacing = 15.0;

            final width =
                (constraints.maxWidth - spacing * (columns - 1)) / columns;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,

              children: [
                SizedBox(
                  width: width,

                  child: carteStatistique(
                    '${beaches.length}',
                    context.tr('destinations'),
                    Icons.beach_access_rounded,
                    AppTheme.secondary,
                    () => changePage(1),
                  ),
                ),

                SizedBox(
                  width: width,

                  child: carteStatistique(
                    '${favorites.length}',
                    context.tr('favorites'),
                    Icons.favorite_rounded,
                    AppTheme.danger,
                    () => changePage(2),
                  ),
                ),

                SizedBox(
                  width: width,

                  child: carteStatistique(
                    chargement || erreurDonnees ? '—' : '$nombreEscapades',

                    context.tr('escapades'),
                    Icons.calendar_month_rounded,
                    const Color(0xFF2563EB),
                    () => changePage(3),
                  ),
                ),

                SizedBox(
                  width: width,

                  child: carteStatistique(
                    context.tr('my_space'),
                    context.tr('profile'),
                    Icons.person_rounded,
                    const Color(0xFF9333EA),
                    ouvrirProfil,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget carteStatistique(
    String valeur,
    String titre,
    IconData icon,
    Color couleur,
    VoidCallback action,
  ) {
    return HoverCard(
      onTap: action,

      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: surfaceColor,

          borderRadius: BorderRadius.circular(24),

          boxShadow: AppTheme.premiumShadow,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              width: 48,
              height: 48,

              decoration: BoxDecoration(
                color: couleur.withValues(alpha: 0.10),

                borderRadius: BorderRadius.circular(15),
              ),

              child: Icon(icon, color: couleur, size: 25),
            ),

            const SizedBox(height: 16),

            Text(
              valeur,

              maxLines: 1,
              overflow: TextOverflow.ellipsis,

              style: TextStyle(
                color: titleColor,
                fontSize: 23,
                fontWeight: FontWeight.w900,
              ),
            ),

            const SizedBox(height: 5),

            Text(titre, style: TextStyle(color: mutedColor, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  // ========================================
  // DESTINATIONS RESPONSIVE
  // ========================================

  Widget construireDestinations() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 950
            ? 3
            : constraints.maxWidth >= 600
            ? 2
            : 1;

        const spacing = 18.0;

        final width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,

          children: beaches.map((beach) {
            return SizedBox(width: width, child: carteDestination(beach));
          }).toList(),
        );
      },
    );
  }

  Widget carteDestination(Beach beach) {
    return HoverCard(
      onTap: () => ouvrirPlage(beach),

      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(26),
          boxShadow: AppTheme.premiumShadow,
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Stack(
                children: [
                  Hero(
                    tag: 'beach-${beach.name}',

                    child: Image.asset(
                      beach.image,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,

                      errorBuilder: (_, _, _) {
                        return Container(
                          height: 220,
                          color: AppTheme.primary,

                          child: const Center(
                            child: Icon(
                              Icons.beach_access,
                              color: Colors.white,
                              size: 50,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,

                          colors: [Colors.transparent, Color(0xBB000000)],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 14,
                    right: 14,

                    child: ValueListenableBuilder<List<String>>(
                      valueListenable: FavoritesService.favorites,

                      builder: (context, favorites, child) {
                        final actif = FavoritesService.isFavorite(beach);

                        return Material(
                          color: Colors.white,
                          shape: const CircleBorder(),

                          child: IconButton(
                            tooltip: actif
                                ? local(
                                    'Retirer des favoris',
                                    'إزالة من المفضلة',
                                    'Remove from favorites',
                                  )
                                : local(
                                    'Ajouter aux favoris',
                                    'إضافة إلى المفضلة',
                                    'Add to favorites',
                                  ),

                            onPressed: () async {
                              try {
                                await FavoritesService.toggleFavorite(beach);
                              } catch (_) {
                                if (!context.mounted) {
                                  return;
                                }

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      local(
                                        'Impossible de modifier les favoris.',
                                        'تعذر تعديل المفضلة.',
                                        'Unable to update favorites.',
                                      ),
                                    ),
                                  ),
                                );
                              }
                            },

                            icon: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 250),

                              child: Icon(
                                actif
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border,

                                key: ValueKey(actif),

                                color: actif
                                    ? AppTheme.danger
                                    : AppTheme.primary,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 18,

                    child: Text(
                      beach.name,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(18),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: AppTheme.secondary,
                          size: 20,
                        ),

                        const SizedBox(width: 6),

                        Expanded(
                          child: Text(
                            beach.subtitle,

                            style: TextStyle(color: mutedColor, fontSize: 13),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    Text(
                      beach.description,

                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                        color: mutedColor,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton.icon(
                        onPressed: () => ouvrirPlage(beach),

                        icon: const Icon(Icons.explore_outlined),

                        label: Text(context.tr('discover_now')),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ========================================
  // INVITATION AUX ESCAPADES
  // ========================================

  Widget construireInvitation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),

      decoration: BoxDecoration(
        gradient: AppTheme.premiumGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppTheme.premiumShadow,
      ),

      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,

        spacing: 25,
        runSpacing: 20,

        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Icon(
                Icons.flight_takeoff_rounded,
                color: AppTheme.gold,
                size: 35,
              ),

              SizedBox(height: 15),

              Text(
                context.tr('ready_trip'),

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 8),

              Text(
                context.tr('organize_trip'),

                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),

          ElevatedButton.icon(
            onPressed: () => changePage(3),

            icon: const Icon(Icons.calendar_month_rounded),

            label: Text(context.tr('plan_trip')),

            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.gold,
              foregroundColor: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

// ========================================
// EFFETS INTERACTIFS 3D
// ========================================

class HoverCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const HoverCard({super.key, required this.child, required this.onTap});

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool survol = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,

      onEnter: (_) {
        setState(() {
          survol = true;
        });
      },

      onExit: (_) {
        setState(() {
          survol = false;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        curve: Curves.easeOutCubic,

        transformAlignment: Alignment.center,

        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..translateByDouble(0, survol ? -6 : 0, 0, 1)
          ..rotateX(survol ? 0.025 : 0)
          ..rotateY(survol ? -0.025 : 0),

        child: AnimatedScale(
          scale: survol ? 1.015 : 1,

          duration: const Duration(milliseconds: 250),

          child: GestureDetector(
            behavior: HitTestBehavior.opaque,

            onTap: widget.onTap,

            child: widget.child,
          ),
        ),
      ),
    );
  }
}
