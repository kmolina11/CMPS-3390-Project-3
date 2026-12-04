import 'package:flutter/material.dart';
import 'package:project_3/screens/start_screen.dart';
import 'screens/home_screen.dart';
import 'screens/start_screen.dart';

void main() {
  runApp(const TravelApp());
}

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  // This widget is the root.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel app',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 36, 171, 144)),
        useMaterial3: true,
      ),
      home: const StartScreen(),
    );
  }
}
