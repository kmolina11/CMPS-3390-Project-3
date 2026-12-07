// Provides a simple HTTP client for making requests to the Xotelo API.
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> getJson(Uri uri) async {
    final response = await _client
        .get(uri, headers: {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 20));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Request failed with HTTP ${response.statusCode}.');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('The API did not return a JSON object.');
    }

    if (decoded['error'] != null) {
      throw Exception('Xotelo error: ${decoded['error']}');
    }

    return decoded;
  }

  void close() {
    _client.close();
  }
}
