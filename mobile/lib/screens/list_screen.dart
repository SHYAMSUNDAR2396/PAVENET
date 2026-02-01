import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detections')),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (ctx, i) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
              title: Text('Lat: 12.97, Lon: 77.59 #$i'),
              subtitle: const Text('Severity: medium • Confidence: 0.72'),
              trailing: const Text('2 min ago', style: TextStyle(color: Colors.grey)),
            ),
          );
        },
      ),
    );
  }
}
