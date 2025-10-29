import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _service = WeatherService();

  WeatherData? current;
  List<Hourly>? hourly;
  List<Daily>? daily;
  bool loading = false;
  String? errorMessage;

  /// Load weather data by location (latitude & longitude)
  Future<void> loadByLocation(double lat, double lon) async {
    loading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final res = await _service.fetchWeather(lat, lon);
      current = res['current'];
      hourly = res['hourly'];
      daily = res['daily'];
    } catch (e) {
      errorMessage = "Unable to load weather data. Please try again later.";
      debugPrint("WeatherProvider error: $e");
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Load weather data by city name (for SearchScreen)
  Future<void> loadByCity(String city) async {
    loading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final res = await _service.fetchWeatherByCity(city);
      current = res['current'];
      hourly = res['hourly'];
      daily = res['daily'];
    } catch (e) {
      errorMessage = "Failed to fetch weather for $city.";
      debugPrint("WeatherProvider error (city): $e");
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Helper method to check if data is available
  bool get hasData => current != null && hourly != null && daily != null;
}
