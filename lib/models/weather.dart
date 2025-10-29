
class WeatherData {
  final double temp;
  final String description;
  final int humidity;
  final double windSpeed;
  final String icon;

  WeatherData({
    required this.temp,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.icon,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final w = json['weather'][0];
    return WeatherData(
      temp: (json['temp'] is num) ? (json['temp'] as num).toDouble() : 0.0,
      description: w['description'] ?? '',
      humidity: json['humidity'] ?? 0,
      windSpeed: (json['wind_speed'] is num) ? (json['wind_speed'] as num).toDouble() : 0.0,
      icon: w['icon'] ?? '01d',
    );
  }
}

class Hourly {
  final int dt;
  final double temp;
  final String icon;

  Hourly({required this.dt, required this.temp, required this.icon});

  factory Hourly.fromJson(Map<String, dynamic> json) => Hourly(
    dt: json['dt'],
    temp: (json['temp'] is num) ? (json['temp'] as num).toDouble() : 0.0,
    icon: json['weather'][0]['icon'],
  );
}

class Daily {
  final int dt;
  final double min;
  final double max;
  final String icon;

  Daily({required this.dt, required this.min, required this.max, required this.icon});

  factory Daily.fromJson(Map<String, dynamic> json) => Daily(
    dt: json['dt'],
    min: (json['temp']['min'] is num) ? (json['temp']['min'] as num).toDouble() : 0.0,
    max: (json['temp']['max'] is num) ? (json['temp']['max'] as num).toDouble() : 0.0,
    icon: json['weather'][0]['icon'],
  );
}
