import 'api_client.dart';

/// Handles requests to Xotelo's hotel data API.
class XoteloService {
  final ApiClient apiClient;
  static const String _baseUrl = 'data.xotelo.com';

  XoteloService(this.apiClient);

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

    final response = await apiClient.getJson(uri);
    final result = response['result'];

    if (result is! Map<String, dynamic>) {
      throw const FormatException('Xotelo response did not contain a result object.');
    }

    final rawList = result['list'];
    final hotels = rawList is List
        ? rawList
            .whereType<Map>()
            .map((hotel) => Map<String, dynamic>.from(hotel))
            .toList()
        : <Map<String, dynamic>>[];

    return {
      'status': hotels.isEmpty ? 'no_results' : 'ok',
      'total_count': result['total_count'] ?? hotels.length,
      'items': hotels,
      'timestamp': response['timestamp'],
    };
  }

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

    final response = await apiClient.getJson(uri);
    final result = response['result'];

    if (result is! Map<String, dynamic>) {
      throw const FormatException('Xotelo rates response did not contain a result object.');
    }

    return {
      'status': 'ok',
      'check_in': result['chk_in'],
      'check_out': result['chk_out'],
      'rates': result['rates'] is List ? result['rates'] : <dynamic>[],
      'timestamp': response['timestamp'],
    };
  }
}
