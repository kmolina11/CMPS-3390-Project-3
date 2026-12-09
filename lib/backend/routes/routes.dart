// Defines the routes for the backend HTTP server.
import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../controllers/controller.dart';
/// Creates and returns the router for the travel backend API.
Router createTravelRoutes(Controller controller) {
  final router = Router();

  router.get('/api/health', (Request request) {
    return Response.ok(
      jsonEncode({'status': 'ok', 'service': 'sidequestbackend'}),
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  });
  /// Retrieves a list of all available travel destinations.
  router.get('/api/destinations', controller.getDestinations);
  /// Retrieves a random travel destination along with nearby attractions and hotels.
  router.get('/api/travel/random', controller.getRandomDestination);

  return router;
}
