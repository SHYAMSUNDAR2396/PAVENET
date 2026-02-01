import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/sensor_service.dart';
import '../services/backend_service.dart';
import '../widgets/detection_alert.dart';

class DriveScreen extends StatefulWidget {
  const DriveScreen({super.key});

  @override
  State<DriveScreen> createState() => _DriveScreenState();
}

class _DriveScreenState extends State<DriveScreen> {
  final SensorService _sensorService = SensorService(bufferSize: 75, spikeThreshold: 4.0);
  final BackendService _backend = BackendService();

  bool _isMonitoring = false;
  double _speedKmh = 0.0;
  StreamSubscription<Position>? _gpsSub;

  @override
  void initState() {
    super.initState();
    _ensurePermissions();
  }

  Future<void> _ensurePermissions() async {
    await Geolocator.requestPermission();
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // In a real app, prompt user to enable GPS
    }
  }

  void _toggle() async {
    if (_isMonitoring) {
      await _stop();
    } else {
      await _start();
    }
  }

  Future<void> _start() async {
    setState(() => _isMonitoring = true);

    _gpsSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 10),
    ).listen((pos) {
      setState(() => _speedKmh = (pos.speed * 3.6));
    });

    await _sensorService.start(({required double intensity, required List<Map<String, dynamic>> window}) async {
      if (!mounted) return;
      final pos = await Geolocator.getCurrentPosition();

      if (context.mounted) {
        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (ctx) => DetectionAlert(
            intensity: intensity,
            speedKmh: _speedKmh,
            onConfirm: () {
              Navigator.pop(ctx);
              _backend.sendDetection(
                window: window,
                speedKmh: _speedKmh,
                latitude: pos.latitude,
                longitude: pos.longitude,
              );
            },
            onFalseAlarm: () => Navigator.pop(ctx),
          ),
        );
      }
    });
  }

  Future<void> _stop() async {
    await _sensorService.stop();
    await _gpsSub?.cancel();
    setState(() {
      _isMonitoring = false;
      _speedKmh = 0.0;
    });
  }

  @override
  void dispose() {
    _sensorService.stop();
    _gpsSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drive Mode')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_speedKmh.toStringAsFixed(0), style: const TextStyle(fontSize: 96, fontWeight: FontWeight.w300, color: Colors.blueAccent)),
                  const Text('km/h', style: TextStyle(fontSize: 20, color: Colors.grey)),
                  const SizedBox(height: 12),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.circle, size: 12, color: _isMonitoring ? Colors.green : Colors.red),
                    const SizedBox(width: 8),
                    Text(_isMonitoring ? 'Monitoring road conditions in real time' : 'Tap start to begin', style: const TextStyle(color: Colors.white70))
                  ])
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _toggle,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isMonitoring ? Colors.redAccent : Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                child: Text(_isMonitoring ? 'STOP DRIVE' : 'START DRIVE', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          )
        ],
      ),
    );
  }
}
