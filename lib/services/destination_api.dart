import 'dart:convert';
import 'package:http/http.dart' as http;

import '../placeholder models/destination.dart';

class DestinationApi {
    Future<Destination> getRandomDestination() async {
    final url = Uri.parse('http://api.opentripmap.com/0.1/en/places/autosuggest');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Could not load a destination');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;

    return Destination(
      city: json['city'] as String,
      country: json['country'] as String,
      description: json['description'] as String,
    );
  }

}