// Provides a list of destinations and a function to get a random destination.
import '../models/destination.dart';

/// A list of predefined travel destinations.
/// Each destination includes an ID, name, country, latitude, longitude, and Xotelo location key.
const List<Destination> destinations = [
  Destination(
    id: 'paris',
    name: 'Paris',
    country: 'France',
    latitude: 48.8566,
    longitude: 2.3522,
    xoteloLocationKey: 'g187147',
  ),
  Destination(
    id: 'rome',
    name: 'Rome',
    country: 'Italy',
    latitude: 41.9028,
    longitude: 12.4964,
    xoteloLocationKey: 'g187791',
  ),
  Destination(
    id: 'tokyo',
    name: 'Tokyo',
    country: 'Japan',
    latitude: 35.6762,
    longitude: 139.6503,
    xoteloLocationKey: 'g298184',
  ),
  Destination(
    id: 'barcelona',
    name: 'Barcelona',
    country: 'Spain',
    latitude: 41.3874,
    longitude: 2.1686,
    xoteloLocationKey: 'g187497',
  ),
  Destination(
    id: 'london',
    name: 'London',
    country: 'United Kingdom',
    latitude: 51.5072,
    longitude: -0.1276,
    xoteloLocationKey: 'g186338',
  ),
];