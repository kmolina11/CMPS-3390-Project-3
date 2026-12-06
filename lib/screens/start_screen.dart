import 'package:flutter/material.dart';
import 'package:project_3/screens/home_screen.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen>{
  String _selectedDistance = "Regional";

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plan your trip')),
      body: Center(
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
          children: [
            const Text('How Far Do You Want To Go'),
            DropdownButton<String>(
              value: _selectedDistance,
              items: const [
                DropdownMenuItem(value: 'Regional', child: Text('Regional')),
                DropdownMenuItem(value: 'Domestic', child: Text('Domestic')),
                DropdownMenuItem(value: 'International', child: Text('International')),
              ],
              onChanged: (newValue) {
                if (newValue == null) return;

                setState(() {
                  _selectedDistance = newValue;
                });
              },
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomeScreen(
                      preferredDistance: _selectedDistance,
                    ),
                  ),
                );
              },
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
