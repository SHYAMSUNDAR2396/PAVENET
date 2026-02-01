class DetectionEvent {
  final String id;
  final double latitude;
  final double longitude;
  final String eventType; // pothole | speed_breaker | rough_road | normal_road | sensor_noise
  final String? severity; // low | medium | high | null
  final double confidence; // 0.0 - 1.0
  final DateTime timestamp;

  DetectionEvent({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.eventType,
    required this.severity,
    required this.confidence,
    required this.timestamp,
  });

  factory DetectionEvent.fromJson(Map<String, dynamic> json) {
    return DetectionEvent(
      id: json['id'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      eventType: json['event_type'] ?? 'normal_road',
      severity: json['severity'],
      confidence: (json['confidence'] ?? 0).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'latitude': latitude,
      'longitude': longitude,
      'event_type': eventType,
      'severity': severity,
      'confidence': confidence,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
