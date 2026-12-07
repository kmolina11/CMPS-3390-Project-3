// Provides a list of destinations and a function to get a random destination.
import 'dart:math';

import '../models/destination.dart';

const destinations = <Destination>[
  Destination(
    id: 'paris',
    name: 'Paris',
    country: 'France',
    xoteloLocationKey: 'g187147',
  ),
  Destination(
    id: 'rome',
    name: 'Rome',
    country: 'Italy',
    xoteloLocationKey: 'g187791',
  ),
  Destination(
    id: 'tokyo',
    name: 'Tokyo',
    country: 'Japan',
    xoteloLocationKey: 'g298184',
  ),
  Destination(
    id: 'barcelona',
    name: 'Barcelona',
    country: 'Spain',
    xoteloLocationKey: 'g187497',
  ),
  Destination(
    id: 'london',
    name: 'London',
    country: 'United Kingdom',
    xoteloLocationKey: 'g186338',
  ),
];

Destination getRandomDestination() {
  final random = Random();
  return destinations[random.nextInt(destinations.length)];
}
