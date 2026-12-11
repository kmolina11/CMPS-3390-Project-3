import 'api_destination.dart';

class TravelResults {
  final ApiDestination destination;
  final List<Attraction> attractions;
  final List<Hotel> hotels;
  final String attractionStatus;
  final String attractionMessage;
  final String hotelStatus;
  final String hotelMessage;

  const TravelResults({
    required this.destination,
    required this.attractions,
    required this.hotels,
    required this.attractionStatus,
    required this.attractionMessage,
    required this.hotelStatus,
    required this.hotelMessage,
  });

  factory TravelResults.fromJson(Map<String, dynamic> json) {
    final attractionData = _asMap(json['attractions']);
    final hotelData = _asMap(json['hotels']);

    return TravelResults(
      destination: ApiDestination.fromjson(_asMap(json['destination'])),
      attractions: _asMapList(attractionData['items'])
          .map(Attraction.fromJson)
          .toList(),
      hotels: _asMapList(hotelData['items']).map(Hotel.fromJson).toList(),
      attractionStatus: attractionData['status']?.toString() ?? '',
      attractionMessage: attractionData['message']?.toString() ?? '',
      hotelStatus: hotelData['status']?.toString() ?? '',
      hotelMessage: hotelData['message']?.toString() ?? '',
    );
  }
}

class Attraction {
  final String name;
  final String kinds;
  final String description;
  final String imageUrl;
  final String url;
  final double? popularityScore;
  final double? distanceMeters;

  const Attraction({
    required this.name,
    required this.kinds,
    required this.description,
    required this.imageUrl,
    required this.url,
    required this.popularityScore,
    required this.distanceMeters,
  });

  factory Attraction.fromJson(Map<String, dynamic> json) {
    return Attraction(
      name: json['name']?.toString() ?? 'Unnamed attraction',
      kinds: json['kinds']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      imageUrl: json['image']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      popularityScore: _asDouble(json['rating']),
      distanceMeters: _asDouble(json['distance_meters']),
    );
  }
}

class Hotel {
  final String name;
  final String type;
  final String imageUrl;
  final String url;
  final double? reviewRating;
  final int? reviewCount;
  final double? minimumPrice;
  final double? maximumPrice;

  const Hotel({
    required this.name,
    required this.type,
    required this.imageUrl,
    required this.url,
    required this.reviewRating,
    required this.reviewCount,
    required this.minimumPrice,
    required this.maximumPrice,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    final review = _asMap(json['review_summary']);
    final prices = _asMap(json['price_ranges']);

    return Hotel(
      name: json['name']?.toString() ?? 'Unnamed hotel',
      type: json['accommodation_type']?.toString() ?? 'Accommodation',
      imageUrl: json['image']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      reviewRating: _asDouble(review['rating']),
      reviewCount: _asInt(review['count']),
      minimumPrice: _asDouble(prices['minimum']),
      maximumPrice: _asDouble(prices['maximum']),
    );
  }
}

Map<String, dynamic> _asMap(dynamic value) {
  if (value is Map) {
    return Map<String, dynamic>.from(value);
  }
  return <String, dynamic>{};
}

List<Map<String, dynamic>> _asMapList(dynamic value) {
  if (value is! List) return [];

  return value
      .whereType<Map>()
      .map((item) => Map<String, dynamic>.from(item))
      .toList();
}

double? _asDouble(dynamic value) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '');
}

int? _asInt(dynamic value) {
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '');
}