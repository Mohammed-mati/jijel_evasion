import 'dart:convert';

import 'package:http/http.dart' as http;

class WeatherService {
  static Future<Map<String, dynamic>> getWeather() async {
    final url = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '36.8210',
      'longitude': '5.7667',
      'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m',
      'daily':
          'weather_code,temperature_2m_max,temperature_2m_min,uv_index_max',
      'timezone': 'Africa/Algiers',
      'forecast_days': '7',
    });

    final response = await http.get(url).timeout(const Duration(seconds: 20));

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }

    throw Exception('Impossible de recuperer la meteo.');
  }

  static String description(int code) {
    if (code == 0) return 'Ensoleille';
    if (code <= 2) return 'Partiellement nuageux';
    if (code == 3) return 'Nuageux';
    if (code <= 48) return 'Brouillard';
    if (code <= 57) return 'Bruine';
    if (code <= 67) return 'Pluie';
    if (code <= 77) return 'Neige';
    if (code <= 82) return 'Averses';
    if (code <= 86) return 'Averses de neige';

    return 'Orage';
  }

  static String emoji(int code) {
    if (code == 0) return '☀️';
    if (code <= 2) return '⛅';
    if (code == 3) return '☁️';
    if (code <= 48) return '🌫️';
    if (code <= 67) return '🌧️';
    if (code <= 77) return '❄️';
    if (code <= 82) return '🌧️';
    if (code <= 86) return '❄️';

    return '⛈️';
  }
}
