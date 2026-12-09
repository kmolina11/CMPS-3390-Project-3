import 'package:flutter_test/flutter_test.dart';
import 'package:project_3/backend/config/destinations.dart';
import 'package:project_3/backend/config/app_config.dart';
import 'package:project_3/backend/controllers/controller.dart';
import 'package:project_3/backend/services/api_client.dart';
import 'package:project_3/backend/services/opentripmap_service.dart';
import 'package:project_3/backend/services/xotelo_service.dart';

void main() {
  group('Destination catalog', () {
    test('contains at least one destination', () {
      expect(destinations, isNotEmpty);
    });

    test('each destination has an id, name, country, and valid coordinates', () {
      for (final destination in destinations) {
        expect(destination.id, isNotEmpty);
        expect(destination.name, isNotEmpty);
        expect(destination.country, isNotEmpty);
        expect(destination.latitude, inInclusiveRange(-90, 90));
        expect(destination.longitude, inInclusiveRange(-180, 180));
      }
    });

    test('destination IDs are unique', () {
      final ids = destinations.map((destination) => destination.id).toSet();
      expect(ids.length, destinations.length);
    });
  });

  test('random selection returns a destination in the catalog', () {
    // This test does not call either external API; it only tests random selection.
    final apiClient = ApiClient();
    final config = const AppConfig(
      host: '127.0.0.1',
      port: 3000,
      openTripMapApiKey: '',
    );
    final controller = Controller(
      xoteloService: XoteloService(apiClient),
      openTripMapService: OpenTripMapService(
        apiClient: apiClient,
        apiKey: config.openTripMapApiKey,
      ),
    );

    expect(destinations, contains(controller.selectRandomDestination()));
    apiClient.close();
  });
}
