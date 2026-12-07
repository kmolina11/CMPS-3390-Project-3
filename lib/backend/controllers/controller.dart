import 'dart:convert';

import 'package:shelf/shelf.dart';

import '../config/destinations.dart';
import '../models/destination.dart';
import '../services/opentripmap_service.dart';
import '../services/xotelo_service.dart';

class Controller {
  final OpenTripMapService openTripMap;
  final XoteloService xotelo;

  Controller({
    required this.openTripMap,
    required this.xotelo,
  });

  Response health(Request request) {
    return _json({'status': 'ok', 'message': 'Travel backend is running.'});
  }

  Response listDestinations(Request request) {
    return _json({'destinations': destinations.map((d) => d.toJson()).toList()});
  }

  Future<Response> randomTrip(Request request) async {
    final Destination destination = getRandomDestination();

    List<Map<String, dynamic>> attractions = [];
    List<Map<String, dynamic>> hotels = [];
    String attractionStatus = 'ok';
    String hotelStatus = 'ok';

    try {
      attractions = await openTripMap.getAttractions(
        latitude: destination.latitude,
        longitude: destination.longitude,
      );
      if (attractions.isEmpty) attractionStatus = 'no_results';
    } catch (error) {
      attractionStatus = 'unavailable: $error';
    }

    try {
      hotels = await xotelo.getHotels(
        locationKey: destination.xoteloLocationKey,
      );
      if (hotels.isEmpty) hotelStatus = 'no_results';
    } catch (error) {
      hotelStatus = 'not_configured_or_unavailable: $error';
    }

    return _json({
      'destination': destination.toJson(),
      'attractions': {
        'status': attractionStatus,
        'items': attractions,
      },
      'hotels': {
        'status': hotelStatus,
        'items': hotels,
      },
    });
  }

  Response _json(Map<String, dynamic> body) {
    return Response.ok(
      jsonEncode(body),
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  }
}
