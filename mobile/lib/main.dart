import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'screens/drive_screen.dart';
import 'screens/map_screen.dart';
import 'screens/list_screen.dart';
import 'screens/summary_screen.dart';

void main() {
	runApp(const PotholeApp());
}

class PotholeApp extends StatelessWidget {
	const PotholeApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			title: 'Pothole Detection',
			debugShowCheckedModeBanner: false,
			theme: ThemeData(
				brightness: Brightness.dark,
				colorSchemeSeed: Colors.blueAccent,
				useMaterial3: true,
				scaffoldBackgroundColor: const Color(0xFF121212),
			),
			initialRoute: '/',
			routes: {
				'/': (context) => const DashboardScreen(),
				'/drive': (context) => const DriveScreen(),
				'/map': (context) => const MapScreen(),
				'/list': (context) => const ListScreen(),
				'/summary': (context) => const SummaryScreen(),
			},
		);
	}
}

