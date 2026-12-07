import 'api_client.dart';

class XoteloService {
  final ApiClient apiClient;

  XoteloService({required this.apiClient});

  Future<List<Map<String, dynamic>>> getHotels({
    required String locationKey,
  }) async {
    if (locationKey.isEmpty || locationKey.startsWith('REPLACE_WITH_')) {
      throw Exception('Xotelo location_key has not been configured for this city.');
    }

    final uri = Uri.https(
      'data.xotelo.com',
      '/api/list',
      {
        'location_key': locationKey,
        'limit': '10',
        'sort': 'best_value',
      },
    );

    final data = await apiClient.getJson(uri);
    if (data is! Map) return [];

    final result = data['result'];
    if (result is! Map || result['list'] is! List) return [];

    return (result['list'] as List)
        .whereType<Map>()
        .map((hotel) => Map<String, dynamic>.from(hotel))
        .toList();
  }

  Future<Map<String, dynamic>> getHotelRates({
    required String hotelKey,
    required DateTime checkIn,
    required DateTime checkOut,
    String currency = 'USD',
  }) async {
    final uri = Uri.https(
      'data.xotelo.com',
      '/api/rates',
      {
        'hotel_key': hotelKey,
        'chk_in': _date(checkIn),
        'chk_out': _date(checkOut),
        'currency': currency,
      },
    );

    final data = await apiClient.getJson(uri);
    if (data is Map) return Map<String, dynamic>.from(data);
    return {};
  }

  String _date(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
