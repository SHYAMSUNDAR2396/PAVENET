import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pothole Dashboard'),
        actions: [IconButton(onPressed: () => Navigator.pushNamed(context, '/map'), icon: const Icon(Icons.map))],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: _metricCard('Potholes Detected', '0', Colors.orange)),
                const SizedBox(width: 10),
                Expanded(child: _metricCard('High Risk Zones', '0', Colors.redAccent)),
              ],
            ),
            const SizedBox(height: 10),
            _metricCard('Avg Road Quality Score', '—', Colors.green),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/drive'),
              icon: const Icon(Icons.drive_eta),
              label: const Text('START DRIVE MODE'),
            ),
            const SizedBox(height: 24),
            const Text('Recent Alerts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _alertTile('—', '—', '—'),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'History'),
        ],
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/map');
          if (index == 2) Navigator.pushNamed(context, '/list');
        },
      ),
    );
  }

  Widget _metricCard(String title, String value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _alertTile(String location, String severity, String time) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
        title: Text(location),
        subtitle: Text(severity),
        trailing: Text(time, style: const TextStyle(color: Colors.grey)),
      ),
    );
  }
}
