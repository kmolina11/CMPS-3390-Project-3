import 'package:flutter/material.dart';
import 'package:project_3/backend/models/api_destination.dart';
import 'package:project_3/backend/models/travel_results.dart';
import 'package:project_3/screens/destination_screen.dart';
import 'package:project_3/backend/services/travel_api_service.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  final TravelApiService _api = TravelApiService();
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDestination();
  }

  Future<void> _loadDestination() async {
    try {
      final TravelResults results = await _api.getRandomDestination();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => DestinationScreen(result: results),
          ),
        );
    }catch (error) {
      if (!mounted) return;

      setState((){
        _error = error.toString();
      });
    }
  }

  void _retry() {
    setState(() {
      _error = null;      
    });
    _loadDestination();
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null){
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_error!, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _retry,
                 child: const Text('Try again'),
                 ),
              ],
            ),
            ),
        ),
      );
    }

    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Finding your destination...'),
          ],
        ),
      ),
    );
}
}