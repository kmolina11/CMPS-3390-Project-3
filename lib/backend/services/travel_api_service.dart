import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:project_3/backend/models/api_destination.dart';
import 'package:project_3/backend/models/api_destination.dart';
import 'package:shelf/shelf.dart';
import 'package:project_3/backend/models/travel_results.dart';

class TravelApiService {
  static const String _baseUrl = 'http://127.0.0.1:3000';

  Future<TravelResults> getRandomDestination() async {
    final uri = Uri.parse('$_baseUrl/api/travel/random');

    final response = await http.get(uri, headers: {'Accept': 'application/json'}).timeout(const Duration(seconds: 20));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Backend request failed: HTTP ${response.statusCode}');
    }
    final decoded = jsonDecode(response.body);

    if (decoded is! Map){
      throw const FormatException('Backend response was not a JSON object');
    }
    final destinationJson = decoded['destination'];

    if (destinationJson is ! Map){
      throw const FormatException('Backend response did not include destination');
    }

    return TravelResults.fromJson(Map<String, dynamic>.from(decoded),
    );
  }
}

