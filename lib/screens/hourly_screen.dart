
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'package:intl/intl.dart';

class HourlyScreen extends StatelessWidget {
  const HourlyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final list = provider.hourly ?? [];
    return Scaffold(
      appBar: AppBar(title: const Text('Hourly Forecast')),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) {
          final h = list[i];
          final time = DateFormat.jm().format(DateTime.fromMillisecondsSinceEpoch(h.dt * 1000));
          return ListTile(
            leading: Text(time),
            title: Text('\${h.temp.toStringAsFixed(1)}°C'),
            subtitle: Image.network('https://openweathermap.org/img/wn/\${h.icon}@2x.png'),
          );
        },
      ),
    );
  }
}
