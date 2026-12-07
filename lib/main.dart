import 'package:flutter/material.dart';
import 'package:project_3/screens/start_screen.dart';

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
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 36, 171, 144)
          ).copyWith(
            primary: const Color.fromARGB(255, 36, 171, 144)
          ),
          scaffoldBackgroundColor: Color.fromARGB(255, 255, 255, 255),
        appBarTheme: const AppBarTheme(
          backgroundColor:  Color.fromARGB(255, 255, 255, 255),
          foregroundColor: const Color.fromARGB(255, 173, 76, 238),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 76, 238, 173),
            foregroundColor:  const Color.fromARGB(255, 255, 255, 255),
          ),
        ),
        useMaterial3: true,
      ),
      home: const StartScreen(),
    );
  }
}
