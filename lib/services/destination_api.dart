import 'dart:convert';
import 'package:http/http.dart' as http;

<<<<<<< HEAD
import '../placeholder models/destination.dart';

=======
>>>>>>> 49c8c1f636736f4daf925bfa866286488b4e9aa9
class DestinationApi {
  // Address of our local Dart/Shelf backend.
  static const String _baseUrl = 'http://127.0.0.1:3000';

  // Request a random destination, its attractions, and its hotels.
  Future<Map<String, dynamic>> getRandomDestination() async {
    final url = Uri.parse('$_baseUrl/api/travel/random');

    final response = await http.get(url, headers: {'Accept': 'application/json'},
    ).timeout(const Duration(seconds: 30));

    // Check whether the backend request succeeded.
    if (response.statusCode != 200) {
      throw Exception('Could not load destination. Status: ${response.statusCode}',
      );
    }

    // Convert the JSON response into a Dart Map.
    final decoded = jsonDecode(response.body);

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException(
        'Something in the backend went horribly wrong.(Please don\'t get to this point.)',
      );
    }
    /// Return the decoded JSON response as a Dart Map.
    return decoded;
  }
}