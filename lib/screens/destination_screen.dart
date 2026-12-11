import 'package:flutter/material.dart';
import 'package:project_3/backend/models/travel_results.dart';
import 'package:project_3/backend/models/travel_results.dart';
import 'package:project_3/screens/start_screen.dart';

class DestinationScreen extends StatelessWidget {
  final TravelResults result;

  const DestinationScreen({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final destination = result.destination;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your destination'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            '${destination.name}, ${destination.country}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Coordinates: '
            '${destination.latitude.toStringAsFixed(3)}, '
            '${destination.longitude.toStringAsFixed(3)}',
          ),
          const SizedBox(height: 28),

          //attractions 
          Text(
            'Things to do nearby',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (result.attractions.isEmpty)
            Text(_emptyMessage(
              result.attractionMessage,
              'No nearby attractions were found.',
            ))
          else
            SizedBox(
              height: 300,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: result.attractions.length,
                itemBuilder: (context, index) {
                  final attraction = result.attractions[index];

                  return SizedBox(
                    width: 270,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _cardImage(attraction.imageUrl),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  attraction.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                if (attraction.kinds.isNotEmpty)
                                  Text(
                                    attraction.kinds.replaceAll('_', ' '),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                const SizedBox(height: 6),
                                Text(
                                  attraction.description.isEmpty
                                      ? 'Description unavailable.'
                                      : attraction.description,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (attraction.distanceMeters != null)
                                  Text(_formatDistance(
                                    attraction.distanceMeters!,
                                  )),
                                if (attraction.popularityScore != null)
                                  Text(
                                    'OpenTripMap popularity score: '
                                    '${attraction.popularityScore}',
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
            ),

          //hotels
          const SizedBox(height: 28),

          Text(
            'Places to stay',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (result.hotels.isEmpty)
            Text(_emptyMessage(
              result.hotelMessage,
              'No hotel information was found.',
            ))
          else
            SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: result.hotels.length,
                itemBuilder: (context, index) {
                  final hotel = result.hotels[index];

                  return SizedBox(
                    width: 270,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _cardImage(hotel.imageUrl),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hotel.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                Text(hotel.type),
                                if (hotel.reviewRating != null)
                                  Text(
                                    'Review score: ${hotel.reviewRating}'
                                    '${hotel.reviewCount == null ? '' : ' · ${hotel.reviewCount} reviews'}',
                                  ),
                                if (hotel.minimumPrice != null ||
                                    hotel.maximumPrice != null)
                                  Text(
                                    'Listed price range: '
                                    '${hotel.minimumPrice ?? '?'} – '
                                    '${hotel.maximumPrice ?? '?'}',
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
            ),

          const SizedBox(height: 28),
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
    );
  }

  static Widget _cardImage(String imageUrl) {
    if (imageUrl.isEmpty) {
      return Container(
        height: 130,
        width: double.infinity,
        color: Colors.black12,
        child: const Icon(Icons.image_not_supported, size: 40),
      );
    }

    return Image.network(
      imageUrl,
      height: 130,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 130,
          width: double.infinity,
          color: Colors.black12,
          child: const Icon(Icons.broken_image, size: 40),
        );
      },
    );
  }

  static String _emptyMessage(String message, String fallback) {
    return message.isNotEmpty ? message : fallback;
  }

  static String _formatDistance(double meters) {
    if (meters >= 1000) {
      return 'About ${(meters / 1000).toStringAsFixed(1)} km away';
    }
    return 'About ${meters.round()} m away';
  }
}