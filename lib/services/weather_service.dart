import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';
import '../config.dart';

class WeatherService {
  /// Fetch current, hourly, and daily weather using latitude & longitude (One Call API)
  Future<Map<String, dynamic>> fetchWeather(double lat, double lon) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/onecall'
      '?lat=$lat&lon=$lon&exclude=minutely,alerts'
      '&units=metric'
      '&appid=$OPENWEATHER_API_KEY',
    );

    try {
      final res = await http.get(url);

      if (res.statusCode != 200) {
        throw Exception('Failed to load weather: ${res.body}');
      }

      final jsonData = json.decode(res.body);

      final current = WeatherData.fromJson(jsonData['current']);
      final hourly = (jsonData['hourly'] as List)
          .map((e) => Hourly.fromJson(e))
          .toList();
      final daily = (jsonData['daily'] as List)
          .map((e) => Daily.fromJson(e))
          .toList();

      return {'current': current, 'hourly': hourly, 'daily': daily};
    } catch (e) {
      throw Exception('Weather fetch error: $e');
    }
  }

  /// Fetch weather data by city name (used in SearchScreen)
  Future<Map<String, dynamic>> fetchWeatherByCity(String city) async {
    try {
      // Step 1: Convert city -> coordinates using the Geocoding API
      final geoUrl = Uri.parse(
        'https://api.openweathermap.org/geo/1.0/direct?q=$city&limit=1&appid=$OPENWEATHER_API_KEY',
      );

      final geoRes = await http.get(geoUrl);
      if (geoRes.statusCode != 200) {
        throw Exception('Failed to fetch coordinates for $city');
      }

      final geoData = json.decode(geoRes.body);
      if (geoData.isEmpty) {
        throw Exception('No location found for $city');
      }

      final lat = geoData[0]['lat'];
      final lon = geoData[0]['lon'];

      // Step 2: Use those coordinates to fetch full weather data
      return await fetchWeather(lat, lon);
    } catch (e) {
      throw Exception('Weather fetch by city error: $e');
    }
  }

  /// Generate radar tile URL for map layers (e.g., 'precipitation_new', 'clouds_new')
  String radarTileUrl(String layer) {
    return 'https://tile.openweathermap.org/map/$layer/{z}/{x}/{y}.png?appid=$OPENWEATHER_API_KEY';
  }
}
