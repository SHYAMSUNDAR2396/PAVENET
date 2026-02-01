import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../services/backend_service.dart';
import '../models/detection_event.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  final List<Marker> _markers = [];
  final BackendService _backend = BackendService();
  LatLng _center = const LatLng(12.9716, 77.5946);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('City Map (OpenStreetMap)'),
        actions: [
          IconButton(
            tooltip: 'Fetch nearby detections',
            onPressed: _fetchNearby,
            icon: const Icon(Icons.cloud_download),
          ),
          IconButton(
            tooltip: 'Add demo marker',
            onPressed: _addDemoMarker,
            icon: const Icon(Icons.add_location_alt),
          ),
        ],
      ),
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: _center,
          initialZoom: 12,
          interactionOptions: const InteractionOptions(flags: InteractiveFlag.all),
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.pothole_detection_app',
          ),
          MarkerLayer(markers: _markers),
        ],
      ),
    );
  }

  void _addDemoMarker() {
    const lat = 12.9716;
    const lon = 77.5946;
    final m = Marker(
      point: const LatLng(lat, lon),
      width: 40,
      height: 40,
      child: const Icon(Icons.location_on, size: 36, color: Colors.orange),
    );
    setState(() => _markers.add(m));
  }

  Future<void> _fetchNearby() async {
    try {
      // For demo, call without radius; backend may default to a sensible set
      final List<DetectionEvent> items = await _backend.fetchPotholes();
      final markers = items.map((e) {
        return Marker(
          point: LatLng(e.latitude, e.longitude),
          width: 44,
          height: 44,
          child: Tooltip(
            message: '${e.eventType} • sev: ${e.severity ?? '-'} • conf: ${(e.confidence * 100).toStringAsFixed(0)}%',
            child: Icon(
              Icons.warning_amber_rounded,
              color: (e.severity == 'high') ? Colors.redAccent : (e.severity == 'medium') ? Colors.orange : Colors.yellow,
              size: 36,
            ),
          ),
        );
      }).toList();

      setState(() => _markers
        ..clear()
        ..addAll(markers));

      if (items.isNotEmpty) {
        _center = LatLng(items.first.latitude, items.first.longitude);
        _mapController.move(_center, 13);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to fetch detections')),
      );
    }
  }
}
