import 'dart:async';
import 'package:sensors_plus/sensors_plus.dart';

typedef DetectionCallback = void Function({
  required double intensity,
  required List<Map<String, dynamic>> window,
});

class SensorService {
  final int bufferSize;
  final double spikeThreshold; // m/s² on z-axis
  final List<UserAccelerometerEvent> _buffer = [];
  StreamSubscription<UserAccelerometerEvent>? _sub;

  SensorService({this.bufferSize = 75, this.spikeThreshold = 4.0});

  Future<void> start(DetectionCallback onDetect) async {
    _sub = userAccelerometerEventStream().listen((event) {
      _buffer.add(event);
      if (_buffer.length > bufferSize) _buffer.removeAt(0);

      final z = event.z.abs();
      if (z > spikeThreshold) {
        final ts = DateTime.now().millisecondsSinceEpoch;
        final window = _buffer
            .map((e) => {
                  'timestamp_ms': ts, // approximate; real impl should use stream timestamps
                  'ax': e.x,
                  'ay': e.y,
                  'az': e.z,
                })
            .toList();
        onDetect(intensity: z, window: window);
      }
    });
  }

  Future<void> stop() async {
    await _sub?.cancel();
    _sub = null;
    _buffer.clear();
  }
}
