import 'package:flutter/material.dart';
import '../models/destination.dart';
import 'destination_screen.dart';
import 'loading_screen.dart';

class HomeScreen extends StatelessWidget {
  final String preferredDistance;
  const HomeScreen({
    super.key,
    required this.preferredDistance,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoadingScreen(
                      destination: Destination(
                        city: 'Kyoto',
                        country: 'Japan',
                        description: 'A city known for its temples and gardens.',
                        ),
                      ),
                    ),
                  );
                },
            child: const Text('Take me Somewhere?'),
          ),
        ],
      ),
    ),
  );
 }
}