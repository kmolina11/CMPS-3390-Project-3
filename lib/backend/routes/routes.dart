import 'package:shelf_router/shelf_router.dart';

import '../controllers/controller.dart';

Router createTravelRoutes(Controller controller) {
  final router = Router();

  router.get('/api/health', controller.health);
  router.get('/api/destinations', controller.listDestinations);
  router.get('/api/travel/random', controller.randomTrip);

  return router;
}
