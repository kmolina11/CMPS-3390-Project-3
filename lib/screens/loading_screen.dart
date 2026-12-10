import 'package:flutter/material.dart';
import 'package:project_3/backend/models/destination.dart';
import 'destination_screen.dart';

class LoadingScreen extends StatefulWidget {
  final Destination destination;

  const LoadingScreen({
    super.key,
    required this.destination,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    _loadDestination();
  }

  Future<void> _loadDestination() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => DestinationScreen(
        destination: widget.destination,
        ),
        ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Lets see where to go...')
          ]
        ),
      ),
    );
  }
}