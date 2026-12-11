import 'package:flutter/material.dart';

import '../services/weather_service.dart';
import '../theme/app_theme.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  late Future<Map<String, dynamic>> weather;

  @override
  void initState() {
    super.initState();
    weather = WeatherService.getWeather();
  }

  Future<void> actualiser() async {
    final nouvelleMeteo = WeatherService.getWeather();

    setState(() {
      weather = nouvelleMeteo;
    });

    try {
      await nouvelleMeteo;
    } catch (_) {
      // FutureBuilder affiche le message d'erreur.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Météo de Jijel'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Actualiser',
            onPressed: actualiser,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),

      body: FutureBuilder<Map<String, dynamic>>(
        future: weather,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off_rounded, size: 65),

                  const SizedBox(height: 15),

                  const Text('Impossible de charger la météo.'),

                  const SizedBox(height: 15),

                  ElevatedButton.icon(
                    onPressed: actualiser,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          final data = snapshot.data!;
          final current = data['current'];
          final daily = data['daily'];

          final code = (current['weather_code'] as num).toInt();

          return RefreshIndicator(
            onRefresh: actualiser,

            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                cartePrincipale(current, code),

                const SizedBox(height: 25),

                Text(
                  'Conditions actuelles',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                const SizedBox(height: 15),

                Wrap(
                  spacing: 15,
                  runSpacing: 15,
                  children: [
                    carteInfo(
                      Icons.thermostat_rounded,
                      'Ressenti',
                      '${current['apparent_temperature']} °C',
                      Colors.orange,
                    ),

                    carteInfo(
                      Icons.water_drop_rounded,
                      'Humidité',
                      '${current['relative_humidity_2m']} %',
                      Colors.blue,
                    ),

                    carteInfo(
                      Icons.air_rounded,
                      'Vent',
                      '${current['wind_speed_10m']} km/h',
                      AppTheme.turquoise,
                    ),

                    carteInfo(
                      Icons.wb_sunny_rounded,
                      'UV maximum du jour',
                      '${daily['uv_index_max'][0]}',
                      Colors.amber,
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Text(
                  'Prévisions sur 7 jours',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                const SizedBox(height: 15),

                ...List.generate(
                  (daily['time'] as List).length,
                  (index) => cartePrevision(daily, index),
                ),

                const SizedBox(height: 20),

                carteConseil(
                  code,
                  (current['wind_speed_10m'] as num).toDouble(),
                ),

                const SizedBox(height: 25),

                const Center(
                  child: Text('Données météorologiques : Open-Meteo'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget cartePrincipale(Map<String, dynamic> current, int code) {
    return Container(
      padding: const EdgeInsets.all(30),

      decoration: BoxDecoration(
        gradient: AppTheme.premiumGradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: AppTheme.premiumShadow,
      ),

      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on_rounded, color: Colors.white),

              SizedBox(width: 8),

              Text(
                'Jijel, Algérie',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            WeatherService.emoji(code),
            style: const TextStyle(fontSize: 85),
          ),

          Text(
            '${current['temperature_2m']} °C',

            style: const TextStyle(
              color: Colors.white,
              fontSize: 55,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            WeatherService.description(code),

            style: const TextStyle(color: Colors.white70, fontSize: 20),
          ),

          const SizedBox(height: 15),

          const Text(
            'Conditions météorologiques actuelles',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget carteInfo(IconData icon, String titre, String valeur, Color couleur) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: 165,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: colors.outlineVariant),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(icon, color: couleur, size: 32),

          const SizedBox(height: 15),

          Text(
            valeur,
            style: TextStyle(
              color: colors.onSurface,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(titre, style: TextStyle(color: colors.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget cartePrevision(Map<String, dynamic> daily, int index) {
    final colors = Theme.of(context).colorScheme;

    final code = (daily['weather_code'][index] as num).toInt();

    final date = DateTime.parse(daily['time'][index] as String);

    const jours = [
      'Lundi',
      'Mardi',
      'Mercredi',
      'Jeudi',
      'Vendredi',
      'Samedi',
      'Dimanche',
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),

      child: Row(
        children: [
          Expanded(
            child: Text(
              index == 0 ? "Aujourd'hui" : jours[date.weekday - 1],

              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          Text(
            WeatherService.emoji(code),
            style: const TextStyle(fontSize: 30),
          ),

          const SizedBox(width: 12),

          Text(
            '${daily['temperature_2m_max'][index]}°',

            style: const TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 12),

          Text(
            '${daily['temperature_2m_min'][index]}°',

            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget carteConseil(int code, double vent) {
    String conseil;

    if (code >= 95) {
      conseil = 'Orage prévu. Évitez les activités en extérieur.';
    } else if (vent >= 40) {
      conseil = 'Vent fort. Soyez prudent près du littoral.';
    } else if (code >= 51) {
      conseil = 'Prévoyez une activité à l’abri des précipitations.';
    } else if (code <= 2) {
      conseil =
          'Temps favorable aux promenades. Pensez à la protection solaire.';
    } else {
      conseil = 'Consultez les conditions locales avant votre sortie.';
    }

    return Container(
      padding: const EdgeInsets.all(25),

      decoration: BoxDecoration(
        gradient: AppTheme.premiumGradient,
        borderRadius: BorderRadius.circular(25),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Icon(
            Icons.beach_access_rounded,
            color: AppTheme.gold,
            size: 35,
          ),

          const SizedBox(height: 12),

          const Text(
            'Conseil du jour',

            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            conseil,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),

          const SizedBox(height: 10),

          const Text(
            'Vérifiez également les alertes locales et les conditions de baignade.',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
