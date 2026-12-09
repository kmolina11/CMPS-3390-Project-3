import 'package:shelf/shelf.dart';

import 'config/app_config.dart';
import 'controllers/controller.dart';
import 'routes/routes.dart';
import 'services/api_client.dart';
import 'services/opentripmap_service.dart';
import 'services/xotelo_service.dart';

/// Creates and configures the main request handler for the application.
Handler createHandler({required AppConfig config}) {
  final apiClient = ApiClient();
  final xoteloService = XoteloService(apiClient);
  final openTripMapService = OpenTripMapService(
    apiClient: apiClient,
    apiKey: config.openTripMapApiKey,
  );
  final controller = Controller(
    xoteloService: xoteloService,
    openTripMapService: openTripMapService,
  );
  final router = createTravelRoutes(controller);
/// Configures the middleware pipeline with logging and CORS support.
  final pipeline = const Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(_corsMiddleware);

  return pipeline.addHandler(router.call);
}
/// CORS headers used for handling cross-origin requests.
/// Provides the CORS headers for preflight and actual requests.
/// This middleware handles OPTIONS requests and adds the necessary CORS headers to all responses.
Middleware get _corsMiddleware => (Handler innerHandler) {
      return (Request request) async {
        if (request.method == 'OPTIONS') {
          return Response.ok('', headers: _corsHeaders);
        }

        final response = await innerHandler(request);
        return response.change(headers: _corsHeaders);
      };
    };
/// The actual CORS headers used in the middleware.
const Map<String, String> _corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, OPTIONS',
  'Access-Control-Allow-Headers': 'Origin, Content-Type, Accept',
};
