import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:project_3/placeholder%20models/destination_placeholder.dart' as placeholder;
import 'package:project_3/screens/loading_screen.dart';

class HomeScreen extends StatelessWidget {
  final String preferredDistance;

  const HomeScreen({
    super.key,
    required this.preferredDistance,
  });
//list of sample destinations
  static const List<placeholder.DestinationPlaceholder> _destinations = [
  placeholder.DestinationPlaceholder(
      city: 'Kyoto',
      country: 'Japan',
      description: 'Temples, gardens, and historic streets.',
      imageAsset: 'lib/assets/images/travel card image1.jpg',
    ),
    placeholder.DestinationPlaceholder(
      city: 'Lisbon',
      country: 'Portugal',
      description: 'Colorful streets and coastal views.',
      imageAsset: 'lib/assets/images/travel card image2.jpg',
    ),
    placeholder.DestinationPlaceholder(
      city: 'Reykjavik',
      country: 'Iceland',
      description: 'Hot springs and dramatic landscapes.',
      imageAsset: 'lib/assets/images/travel card image3.jpg',
    ),
  ];
// Destination carrosel and transition button
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Possible Destinations')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Trip length: $preferredDistance',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 16),
            DestinationCarousel(destinations: _destinations),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final random = Random();
                    final destination = _destinations[
                        random.nextInt(_destinations.length)];

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            LoadingScreen(),
                      ),
                    );
                  },
                  child: const Text("Let's Go!"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DestinationCarousel extends StatefulWidget {
  final List<placeholder.DestinationPlaceholder> destinations;

  const DestinationCarousel({
    super.key,
    required this.destinations,
  });

  @override
  State<DestinationCarousel> createState() => _DestinationCarouselState();
}

class _DestinationCarouselState extends State<DestinationCarousel> {
  late final PageController _controller;
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();

    _controller = PageController(viewportFraction: 0.84);

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_controller.hasClients || widget.destinations.isEmpty) return;

      _currentPage++;
      _controller.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.destinations.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 420,
      child: PageView.builder(
        controller: _controller,
        onPageChanged: (page) {
          _currentPage = page;
        },
        itemBuilder: (context, index) {
          final place =
              widget.destinations[index % widget.destinations.length];

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 10,
            ),
            child: Card(
              elevation: 8,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (place.imageAsset != null)
                    Image.asset(
                      place.imageAsset!,
                      fit: BoxFit.cover,
                    )
                  else
                    Container(color: Colors.blueGrey),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black87,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${place.city}, ${place.country}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          place.description,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}