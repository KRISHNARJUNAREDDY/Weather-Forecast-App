
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'hourly_screen.dart';
import 'daily_screen.dart';

class CurrentWeatherScreen extends StatelessWidget {
  const CurrentWeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final c = provider.current;
    if (c == null) return const Scaffold(body: Center(child: Text('No data')));
    return Scaffold(
      appBar: AppBar(title: const Text('Current Weather')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Text('\${c.temp.toStringAsFixed(1)}°C', style: const TextStyle(fontSize: 48)),
          Text(c.description),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HourlyScreen()));
          }, child: const Text('Hourly Forecast')),
          ElevatedButton(onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DailyScreen()));
          }, child: const Text('7-Day Forecast')),
        ],
      ),
    );
  }
}
