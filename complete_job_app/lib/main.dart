import 'package:flutter/material.dart';

import 'ui/complete_job_screen.dart';

void main() {
  runApp(const CompleteJobApp());
}

class CompleteJobApp extends StatelessWidget {
  const CompleteJobApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Complete Job',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF202124)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const CompleteJobScreen(),
    );
  }
}
