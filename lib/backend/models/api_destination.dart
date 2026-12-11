//json returned by backend

class ApiDestination {
  final String id;
  final String name;
  final String country;
  final double latitude;
  final double longitude;
  final bool attractionSearchConfigured;
  final bool hotelSearchConfigured;

  const ApiDestination({
    required this.id,
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.attractionSearchConfigured,
    required this.hotelSearchConfigured,
  });

  factory ApiDestination.fromjson(Map<String, dynamic> json){
    return ApiDestination(
      id: json['id'].toString(),
      name: json['name'].toString(),
      country: json['country'].toString(),
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      attractionSearchConfigured: json['attraction_search_configured'] == true,
      hotelSearchConfigured: json['hotel_search_configured'] == true,
      );
  }
}