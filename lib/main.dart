import 'package:flutter/material.dart';
import 'screens/analytics_screen.dart';

void main() {
  runApp(const HeartsApp());
}

class HeartsApp extends StatelessWidget {
  const HeartsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Analytics',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9B75E0)),
        textTheme: Theme.of(context).textTheme.apply(
          bodyColor: const Color(0xFF1D1B20),
          displayColor: const Color(0xFF1D1B20),
        ),
      ),
      home: const AnalyticsScreen(),
    );
  }
}