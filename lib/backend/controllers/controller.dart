import 'dart:convert';
import 'dart:math';
/// Dart imports for JSON encoding and random number generation.
import 'package:shelf/shelf.dart';
/// Controller for handling requests related to destinations, attractions, and hotels.
import '../config/destinations.dart';
import '../models/destination.dart';
import '../services/opentripmap_service.dart';
import '../services/xotelo_service.dart';

class Controller {
  final XoteloService xoteloService;
  final OpenTripMapService openTripMapService;
  final Random _random;

  /// Creates a new instance of the Controller with the required services.
  Controller({
    required this.xoteloService,
    required this.openTripMapService,
    Random? random,
  }) : _random = random ?? Random();
  /// Retrieves a list of all available destinations with public information.
  /// The response includes the count and a list of destinations.
  Response getDestinations(Request request) {
    final publicDestinations = destinations
        .map((destination) => destination.toPublicJson(
              openTripMapConfigured: openTripMapService.isConfigured,
            ))
        .toList();

    return _jsonResponse({
      'count': publicDestinations.length,
      'items': publicDestinations,
    });
  }
  /// Attempts to retrieve a random destination and its associated attractions and hotels, handling any errors gracefully.
  /// The response includes the destination's public information, a list of nearby attractions, and a list of nearby hotels.
  Future<Response> getRandomDestination(Request request) async {
    final destination = selectRandomDestination();

    final results = await Future.wait([
      _getAttractions(destination),
      _getHotels(destination),
    ]);

    return _jsonResponse({
      'destination': destination.toPublicJson(
        openTripMapConfigured: openTripMapService.isConfigured,
      ),
      'attractions': results[0],
      'hotels': results[1],
    });
  }
  /// Retrieves nearby attractions for the given destination.
  ///
  /// Returns a map containing the status, message, and a list of attractions.
  Future<Map<String, dynamic>> _getAttractions(
    Destination destination,
  ) async {
    if (!openTripMapService.isConfigured) {
      return {
        'status': 'NOTCONFIGURED',
        'message': 'Add OPENTRIPMAP_API_KEY to the project root .env file.',
        'items': <dynamic>[],
      };
    }
    /// Attempts to retrieve nearby attractions and handles any errors gracefully.
    try {
      return await openTripMapService.getNearbyAttractions(
        latitude: destination.latitude,
        longitude: destination.longitude,
        radiusMeters: 5000,
        limit: 10,
      );
    } catch (error) {
      return {
        'status': 'unavailable',
        'message': error.toString(),
        'items': <dynamic>[],
      };
    }
  }

  /// Retrieves nearby hotels for the given destination.
  ///
  /// Returns a map containing the status, message, and a list of hotels.
  Future<Map<String, dynamic>> _getHotels(
    Destination destination,
  ) async {
    if (!destination.hasLocationKey) {
      return {
        'status': 'NOTCONFIGURED',
        'message': 'Add this destination\'s Xotelo location_key in destinations.dart.',
        'items': <dynamic>[],
      };
    }
    /// Sends the GET request to the Xotelo API and processes the response.
    try {
      return await xoteloService.getHotelsByLocationKey(
        locationKey: destination.xoteloLocationKey,
        limit: 10,
      );
    } catch (error) {
      return {
        'status': 'unavailable',
        'message': error.toString(),
        'items': <dynamic>[],
      };
    }
  }

  /// Kept public so destination selection can be tested without external APIs.
  Destination selectRandomDestination() {
    return destinations[_random.nextInt(destinations.length)];
  }

  Response _jsonResponse(Map<String, dynamic> data) {
    return Response.ok(
      jsonEncode(data),
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  }
}
