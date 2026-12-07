import 'dart:async';

import 'package:flutter/material.dart';
import 'package:project_3/models/destination.dart';

class DestinationScreen extends StatelessWidget {
  final Destination destination;

  const DestinationScreen({
    super.key,
    required this.destination,
  });

  @override
  Widget build(BuildContext context) {
    const possibleDestinations = [
      Destination(
        city: 'Kyoto',
        country: 'Japan',
        description: 'Temples, gardens, and historic streets.',
        imageAsset: 'lib/assets/images/travel card image1.jpg',
      ),
      Destination(
        city: 'Lisbon',
        country: 'Portugal',
        description: 'Colorful streets and coastal views.',
        imageAsset: 'lib/assets/images/travel card image2.jpg',
      ),
      Destination(
        city: 'Reykjavik',
        country: 'Iceland',
        description: 'Hot springs and dramatic landscapes.',
        imageAsset: 'lib/assets/images/travel card image3.jpg',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your destination'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${destination.city}, ${destination.country}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                destination.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 32),
              Text(
                'Other places to explore',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              const DestinationCarousel(
                destinations: possibleDestinations,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DestinationCarousel extends StatefulWidget {
  final List<Destination> destinations;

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
      height: 260,
      child: PageView.builder(
        controller: _controller,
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