import 'package:flutter/material.dart';
import 'package:project_3/screens/start_screen.dart';
import 'package:project_3/backend/models/api_destination.dart';

class DestinationScreen extends StatelessWidget {
  final ApiDestination destination;

  const DestinationScreen({
    super.key,
    required this.destination,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your destination'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${destination.name}, ${destination.country}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Coordinates: ${destination.latitude}, ${destination.longitude}',
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StartScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Start over'),
            ),
          ],
        ),
      ),
    );
  }
}