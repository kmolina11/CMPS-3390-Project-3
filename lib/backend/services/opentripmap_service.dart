import 'api_client.dart';

class OpenTripMapService {
  final ApiClient apiClient;
  final String apiKey;

  OpenTripMapService({
    required this.apiClient,
    required this.apiKey,
  });

  Future<List<Map<String, dynamic>>> getAttractions({
    required double latitude,
    required double longitude,
  }) async {
    if (apiKey.isEmpty || apiKey.startsWith('PASTE_')) {
      throw Exception('OpenTripMap API key is not configured.');
    }

    final uri = Uri.https(
      'api.opentripmap.com',
      '/0.1/en/places/radius',
      {
        'radius': '5000',
        'lon': longitude.toString(),
        'lat': latitude.toString(),
        'limit': '10',
        'rate': '2',
        'format': 'json',
        'apikey': apiKey,
      },
    );

    final data = await apiClient.getJson(uri);
    if (data is! List) return [];

    final results = <Map<String, dynamic>>[];
    for (final item in data.take(8)) {
      if (item is! Map || item['xid'] == null) continue;

      try {
        final detailUri = Uri.https(
          'api.opentripmap.com',
          '/0.1/en/places/xid/${item['xid']}',
          {'apikey': apiKey},
        );
        final detail = await apiClient.getJson(detailUri);
        if (detail is Map<String, dynamic>) {
          results.add(detail);
        } else if (detail is Map) {
          results.add(Map<String, dynamic>.from(detail));
        }
      } catch (_) {
      }
    }
    return results;
  }
}
