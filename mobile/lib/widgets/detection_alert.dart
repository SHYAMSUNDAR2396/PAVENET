import 'package:flutter/material.dart';

class DetectionAlert extends StatelessWidget {
  final double intensity;
  final double speedKmh;
  final VoidCallback onConfirm;
  final VoidCallback onFalseAlarm;

  const DetectionAlert({
    super.key,
    required this.intensity,
    required this.speedKmh,
    required this.onConfirm,
    required this.onFalseAlarm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Color(0xFF2C2C2C),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.warning_amber_rounded, size: 50, color: Colors.orange),
          const SizedBox(height: 12),
          const Text("Possible Pothole Detected", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(
            "Intensity: ${intensity.toStringAsFixed(1)} m/s² • Speed: ${speedKmh.toStringAsFixed(0)} km/h",
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(onPressed: onFalseAlarm, child: const Text("False Alarm")),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  child: const Text("Confirm"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
