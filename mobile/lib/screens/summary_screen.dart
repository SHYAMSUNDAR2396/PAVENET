import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drive Summary')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Distance Traveled: 0.0 km', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Potholes Detected: 0', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Avg Road Quality Score: —', style: TextStyle(fontSize: 18)),
            SizedBox(height: 24),
            Text('Route condition: —', style: TextStyle(fontSize: 16, color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
