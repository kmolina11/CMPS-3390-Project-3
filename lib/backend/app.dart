// Connects the services, controller, routes, and middleware to create a Shelf handler for the backend HTTP server.
import 'package:shelf/shelf.dart';

import 'controllers/controller.dart';
import 'routes/routes.dart';
import 'services/api_client.dart';
import 'services/xotelo_service.dart';

Handler createHandler() {
  final apiClient = ApiClient();
  final xoteloService = XoteloService(apiClient);
  final controller = Controller(xoteloService: xoteloService);
  final router = createTravelRoutes(controller);

  final pipeline = const Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(_corsMiddleware);

  return pipeline.addHandler(router.call);
}

Middleware get _corsMiddleware => (Handler innerHandler) {
      return (Request request) async {
        if (request.method == 'OPTIONS') {
          return Response.ok('', headers: _corsHeaders);
        }

        final response = await innerHandler(request);
        return response.change(headers: _corsHeaders);
      };
    };

const Map<String, String> _corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, OPTIONS',
  'Access-Control-Allow-Headers': 'Origin, Content-Type, Accept',
};
