import 'api_client.dart';

/// Handles requests to Xotelo's hotel data API.
class XoteloService {
  final ApiClient apiClient;
  static const String _baseUrl = 'data.xotelo.com';

  XoteloService(this.apiClient);
/// Retrieves a list of hotels for a given location key, with optional pagination and sorting.
  Future<Map<String, dynamic>> getHotelsByLocationKey({
    required String locationKey,
    int limit = 10,
    int offset = 0,
    String sort = 'best_value',
  }) async {
    final uri = Uri.https(_baseUrl, '/api/list', {
      'location_key': locationKey,
      'limit': limit.toString(),
      'offset': offset.toString(),
      'sort': sort,
    });
/// Sends the GET request to the Xotelo API and processes the response.
    final response = await apiClient.getJson(uri);
    final result = response['result'];
/// Validates that the result is a map and throws an exception if not.
    if (result is! Map<String, dynamic>) {
      throw const FormatException('Xotelo response did not contain a result object.');
    }
/// Extracts the list of hotels from the result, ensuring it is a list of maps.
    final rawList = result['list'];
    final hotels = rawList is List
        ? rawList
            .whereType<Map>()
            .map((hotel) => Map<String, dynamic>.from(hotel))
            .toList()
        : <Map<String, dynamic>>[];
/// Returns the structured response containing the status, total count, list of hotels, and timestamp.
    return {
      'status': hotels.isEmpty ? 'no_results' : 'ok',
      'total_count': result['total_count'] ?? hotels.length,
      'items': hotels,
      'timestamp': response['timestamp'],
    };
  }
/// Retrieves hotel rates for a specific hotel, given the check-in and check-out dates, currency, and room details.
  Future<Map<String, dynamic>> getHotelRates({
    required String hotelKey,
    required String checkIn,
    required String checkOut,
    String currency = 'USD',
    int rooms = 1,
    int adults = 1,
  }) async {
    final uri = Uri.https(_baseUrl, '/api/rates', {
      'hotel_key': hotelKey,
      'chk_in': checkIn,
      'chk_out': checkOut,
      'currency': currency,
      'rooms': rooms.toString(),
      'adults': adults.toString(),
    });
/// Sends the GET request to the Xotelo API and processes the response.
    final response = await apiClient.getJson(uri);
    final result = response['result'];

/// Validates that the result is a map and throws an exception if not.
    if (result is! Map<String, dynamic>) {
      throw const FormatException('Xotelo rates response did not contain a result object.');
    }
/// Returns the structured response containing the status, check-in and check-out dates, list of rates, and timestamp.
    return {
      'status': 'ok',
      'check_in': result['chk_in'],
      'check_out': result['chk_out'],
      'rates': result['rates'] is List ? result['rates'] : <dynamic>[],
      'timestamp': response['timestamp'],
    };
  }
}
