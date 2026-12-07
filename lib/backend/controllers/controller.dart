// Handles random destination selection and hotel retrieval from Xotelo.
import 'dart:convert';
import 'dart:math';

import 'package:shelf/shelf.dart';

import '../config/destinations.dart';
import '../models/destination.dart';
import '../services/xotelo_service.dart';

class Controller {
  final XoteloService xoteloService;
  final Random _random;

  Controller({
    required this.xoteloService,
    Random? random,
  }) : _random = random ?? Random();

  Response getDestinations(Request request) {
    final publicDestinations = destinations
        .map((destination) => destination.toPublicJson())
        .toList();

    return _jsonResponse({
      'count': publicDestinations.length,
      'items': publicDestinations,
    });
  }

  Future<Response> getRandomDestination(Request request) async {
    final destination = selectRandomDestination();

    if (!destination.hasLocationKey) {
      return _jsonResponse({
        'destination': destination.toPublicJson(),
        'hotels': {
          'status': 'not_configured',
          'message': 'Add this destination\'s Xotelo location_key in destinations.dart.',
          'items': <dynamic>[],
        },
      });
    }

    try {
      final hotels = await xoteloService.getHotelsByLocationKey(
        locationKey: destination.xoteloLocationKey,
        limit: 10,
      );

      return _jsonResponse({
        'destination': destination.toPublicJson(),
        'hotels': hotels,
      });
    } catch (error) {
      return _jsonResponse({
        'destination': destination.toPublicJson(),
        'hotels': {
          'status': 'unavailable',
          'message': error.toString(),
          'items': <dynamic>[],
        },
      });
    }
  }

  /// Kept public so the destination-selection behavior can be unit tested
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
