import 'api_client.dart';

/// Handles requests to OpenTripMap for tourist attractions and place details.
class OpenTripMapService {
  final ApiClient apiClient;
  final String apiKey;

  static const String _baseUrl = 'api.opentripmap.com';
  static const int _detailsLimit = 6;

  OpenTripMapService({
    required this.apiClient,
    required this.apiKey,
  });
/// Checks if the OpenTripMap service is properly configured with an API key.
  bool get isConfigured => apiKey.trim().isNotEmpty;

  /// Retrieves a list of nearby tourist attractions based on the given latitude, longitude, radius, and limit.
  /// Returns a structured response containing the status, search radius, and list of attractions.
  Future<Map<String, dynamic>> getNearbyAttractions({
    required double latitude,
    required double longitude,
    int radiusMeters = 5000,
    int limit = 10,
  }) async {
    if (!isConfigured) {
      return {
        'status': 'not_configured',
        'message': 'Add OPENTRIPMAP_API_KEY to the project root .env file.',
        'items': <dynamic>[],
      };
    }
    /// Constructs the URI for the nearby attractions request.
    final listUri = Uri.https(_baseUrl, '/0.1/en/places/radius', {
      'radius': radiusMeters.toString(),
      'lon': longitude.toString(),
      'lat': latitude.toString(),
      'limit': limit.toString(),
      'rate': '2',
      'format': 'json',
      'apikey': apiKey,
    });
    /// Sends the GET request to the OpenTripMap API and processes the response.
    final rawPlaces = await apiClient.getJsonList(listUri);
    final basicPlaces = rawPlaces
        .whereType<Map>()
        .map((place) => Map<String, dynamic>.from(place))
        .where((place) => (place['xid']?.toString() ?? '').isNotEmpty)
        .toList();
    /// Returns early if no basic places are found.
    if (basicPlaces.isEmpty) {
      return {
        'status': 'no_results',
        'radius_meters': radiusMeters,
        'items': <dynamic>[],
      };
    }
    /// Enriches the basic places with detailed information from the OpenTripMap API, up to the details limit.
    final placesToEnrich = basicPlaces.take(_detailsLimit).toList();
    final enrichedPlaces = await Future.wait(
      placesToEnrich.map(_getPlaceDetails),
    );
    /// Processes the remaining basic places that were not enriched.
    final remainingPlaces = basicPlaces.skip(_detailsLimit).map(_normalizePlace);
    final items = <Map<String, dynamic>>[
      ...enrichedPlaces,
      ...remainingPlaces,
    ];
    /// Returns the final structured response containing the status, search radius, and list of attractions.
    return {
      'status': items.isEmpty ? 'no_results' : 'ok',
      'radius_meters': radiusMeters,
      'items': items,
    };
  }

  /// Retrieves detailed information for a specific place using its basic information.
  Future<Map<String, dynamic>> _getPlaceDetails(
    Map<String, dynamic> basicPlace,
  ) async {
    final xid = basicPlace['xid'].toString();
    final detailsUri = Uri.https(
      _baseUrl,
      '/0.1/en/places/xid/$xid',
      {'apikey': apiKey},
    );
    /// Attempts to retrieve and normalize the detailed information for the place, handling any errors gracefully.
    try {
      final details = await apiClient.getJson(detailsUri);
      return _normalizePlace(basicPlace, details);
    } catch (_) {
      return _normalizePlace(basicPlace);
    }
  }

  /// Normalizes the place information by combining basic and detailed data into a consistent structure.
  Map<String, dynamic> _normalizePlace(
    Map<String, dynamic> basicPlace, [
    Map<String, dynamic>? details,
  ]) {
    final preview = details?['preview'] is Map
        ? Map<String, dynamic>.from(details!['preview'] as Map)
        : <String, dynamic>{};
    final extracts = details?['wikipedia_extracts'] is Map
        ? Map<String, dynamic>.from(details!['wikipedia_extracts'] as Map)
        : <String, dynamic>{};
    final info = details?['info'] is Map
        ? Map<String, dynamic>.from(details!['info'] as Map)
        : <String, dynamic>{};
    final point = details?['point'] is Map
        ? Map<String, dynamic>.from(details!['point'] as Map)
        : (basicPlace['point'] is Map
            ? Map<String, dynamic>.from(basicPlace['point'] as Map)
            : <String, dynamic>{});
    /// Constructs the description and image fields based on the available detailed information.
    final description = extracts['text']?.toString().trim().isNotEmpty == true
        ? extracts['text'].toString()
        : (info['descr']?.toString() ?? '');
    /// Determines the image URL to use for the place, prioritizing the preview image and falling back to the main image if necessary.
    final image = preview['source']?.toString().isNotEmpty == true
        ? preview['source'].toString()
        : (details?['image']?.toString() ?? '');
    /// Returns the final normalized place information as a structured map.
    return {
      'xid': details?['xid'] ?? basicPlace['xid'],
      'name': details?['name'] ?? basicPlace['name'] ?? 'Unnamed attraction',
      'kinds': details?['kinds'] ?? basicPlace['kinds'] ?? '',
      'rating': details?['rate'] ?? basicPlace['rate'],
      'description': description,
      'image': image,
      'url': details?['otm'] ?? details?['url'] ?? '',
      'wikipedia': details?['wikipedia'] ?? '',
      'distance_meters': basicPlace['dist'],
      'latitude': point['lat'],
      'longitude': point['lon'],
    };
  }
}
