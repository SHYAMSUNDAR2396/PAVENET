import 'package:dio/dio.dart';
import '../models/detection_event.dart';

// Configure this for your environment.
// Android emulator: use http://10.0.2.2:3000
// Physical device: replace with your machine's LAN IP, e.g. http://192.168.1.50:3000
const String backendBaseUrl = String.fromEnvironment('BACKEND_URL', defaultValue: 'http://10.0.2.2:3000');

class BackendService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: backendBaseUrl,
    // Dio v5 expects Duration for timeouts
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<void> sendDetection({
    required List<Map<String, dynamic>> window,
    required double speedKmh,
    required double latitude,
    required double longitude,
    String orientationStatus = 'unknown',
    int samplingRateHz = 50,
  }) async {
    try {
      await _dio.post('/api/detect', data: {
        'sampling_rate': samplingRateHz,
        'speed': speedKmh,
        'orientation_status': orientationStatus,
        'accelerometer_time_series': window,
        'latitude': latitude,
        'longitude': longitude,
      });
    } catch (_) {
      // For demo purposes, ignore network errors
    }
  }

  Future<void> confirmEvent(String eventId, {bool confirmed = true}) async {
    try {
      await _dio.post('/api/confirm', data: {'id': eventId, 'confirmed': confirmed});
    } catch (_) {}
  }

  Future<List<DetectionEvent>> fetchPotholes({double? lat, double? lon, int? radiusMeters}) async {
    try {
      final res = await _dio.get('/api/potholes', queryParameters: {
        if (lat != null) 'lat': lat,
        if (lon != null) 'lon': lon,
        if (radiusMeters != null) 'radius': radiusMeters,
      });
      final data = (res.data as List).cast<Map<String, dynamic>>();
      return data.map((e) => DetectionEvent.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }
}
