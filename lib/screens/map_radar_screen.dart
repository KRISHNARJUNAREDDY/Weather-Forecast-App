import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../services/weather_service.dart';

class MapRadarScreen extends StatefulWidget {
  final double lat, lon;
  const MapRadarScreen({required this.lat, required this.lon, super.key});

  @override
  State<MapRadarScreen> createState() => _MapRadarScreenState();
}

class _MapRadarScreenState extends State<MapRadarScreen> {
  final mapController = MapController();
  final WeatherService _service = WeatherService();
  String layer = 'precipitation_new';

  @override
  Widget build(BuildContext context) {
    final tileUrl = _service.radarTileUrl(layer);
    return Scaffold(
      appBar: AppBar(title: const Text('Map & Radar')),
      body: FlutterMap(
        mapController: mapController,
        options: MapOptions(center: LatLng(widget.lat, widget.lon), zoom: 6.0),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),
          TileLayer(
            // radar overlay
            urlTemplate: tileUrl,
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(widget.lat, widget.lon),
                width: 40,
                height: 40,
                builder: (ctx) =>
                    const Icon(Icons.location_on, size: 36, color: Colors.red),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            layer = (layer == 'precipitation_new')
                ? 'clouds_new'
                : 'precipitation_new';
          });
        },
        tooltip: 'Toggle layer',
        child: const Icon(Icons.swap_horiz),
      ),
    );
  }
}
