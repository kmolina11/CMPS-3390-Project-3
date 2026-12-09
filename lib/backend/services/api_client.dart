import 'dart:convert';

import 'package:http/http.dart' as http;

/// Small HTTP helper shared by the external API services.
class ApiClient {
  /// The underlying HTTP client used for making requests.
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Future<dynamic> _getDecoded(Uri uri) async {
    final response = await _client
        .get(uri, headers: {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 20));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Request failed with HTTP ${response.statusCode}.');
    }

    final dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } on FormatException {
      throw const FormatException('The API did not return valid JSON.');
    }

    if (decoded is Map && decoded['error'] != null) {
      throw Exception('The external API returned an error: ${decoded['error']}');
    }

    return decoded;
  }
  /// Closes the underlying HTTP client. Should be called when the ApiClient is no longer needed.
  Future<Map<String, dynamic>> getJson(Uri uri) async {
    final decoded = await _getDecoded(uri);
    if (decoded is! Map) {
      throw const FormatException('The API did not return a JSON object.');
    }
    return Map<String, dynamic>.from(decoded);
  }
  /// Retrieves a JSON list from the given URI. Throws a FormatException if the response is not a JSON list.
  Future<List<dynamic>> getJsonList(Uri uri) async {
    final decoded = await _getDecoded(uri);
    if (decoded is! List) {
      throw const FormatException('The API did not return a JSON list.');
    }
    return decoded;
  }

  void close() {
    _client.close();
  }
}
