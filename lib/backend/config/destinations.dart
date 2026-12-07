import 'dart:math';

import '../models/destination.dart';

const destinations = <Destination>[
  Destination(
    city: 'Paris',
    country: 'France',
    latitude: 48.8566,
    longitude: 2.3522,
    xoteloLocationKey: 'REPLACE_WITH_PARIS_LOCATION_KEY',
  ),
  Destination(
    city: 'Rome',
    country: 'Italy',
    latitude: 41.9028,
    longitude: 12.4964,
    xoteloLocationKey: 'REPLACE_WITH_ROME_LOCATION_KEY',
  ),
  Destination(
    city: 'Tokyo',
    country: 'Japan',
    latitude: 35.6762,
    longitude: 139.6503,
    xoteloLocationKey: 'REPLACE_WITH_TOKYO_LOCATION_KEY',
  ),
  Destination(
    city: 'Barcelona',
    country: 'Spain',
    latitude: 41.3874,
    longitude: 2.1686,
    xoteloLocationKey: 'REPLACE_WITH_BARCELONA_LOCATION_KEY',
  ),
  Destination(
    city: 'London',
    country: 'United Kingdom',
    latitude: 51.5072,
    longitude: -0.1276,
    xoteloLocationKey: 'REPLACE_WITH_LONDON_LOCATION_KEY',
  ),
];

Destination getRandomDestination() {
  final random = Random();
  return destinations[random.nextInt(destinations.length)];
}
