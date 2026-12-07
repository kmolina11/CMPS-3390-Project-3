import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import 'config/app_config.dart';
import 'controllers/controller.dart';
import 'routes/routes.dart';
import 'services/api_client.dart';
import 'services/opentripmap_service.dart';
import 'services/xotelo_service.dart';

Handler createHandler(AppConfig config) {
  final apiClient = ApiClient();

  final controller = Controller(
    openTripMap: OpenTripMapService(
      apiClient: apiClient,
      apiKey: config.openTripMapApiKey,
    ),
    xotelo: XoteloService(apiClient: apiClient),
  );

  final router = createTravelRoutes(controller);

  return const Pipeline()
      .addMiddleware(_corsMiddleware())
      .addMiddleware(logRequests())
      .addHandler(router);
}

Middleware _corsMiddleware() {
  return (Handler innerHandler) {
    return (Request request) async {
      if (request.method == 'OPTIONS') {
        return Response.ok(
          '',
          headers: {
            'Access-Control-Allow-Origin': 'http://localhost:5000',
            'Access-Control-Allow-Methods': 'GET, OPTIONS',
            'Access-Control-Allow-Headers': 'Origin, Content-Type, Accept',
          },
        );
      }

      final response = await innerHandler(request);
      return response.change(headers: {
        'Access-Control-Allow-Origin': 'http://localhost:5000',
        'Access-Control-Allow-Methods': 'GET, OPTIONS',
        'Access-Control-Allow-Headers': 'Origin, Content-Type, Accept',
      });
    };
  };
}
