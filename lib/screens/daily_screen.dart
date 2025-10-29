import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:intl/intl.dart';
import 'package:weather_forecast_app/providers/weather_provider.dart';

class DailyScreen extends StatelessWidget {
  const DailyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final list = provider.daily ?? [];
    return Scaffold(
      appBar: AppBar(title: const Text('7-Day Forecast')),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) {
          final d = list[i];
          final date = DateFormat.yMMMd().format(
            DateTime.fromMillisecondsSinceEpoch(d.dt * 1000),
          );
          return ListTile(
            leading: Text(date),
            title: Text(
              'Min: \${d.min.toStringAsFixed(1)}°C  Max: \${d.max.toStringAsFixed(1)}°C',
            ),
            trailing: Image.network(
              'https://openweathermap.org/img/wn/\${d.icon}@2x.png',
            ),
          );
        },
      ),
    );
  }
}
