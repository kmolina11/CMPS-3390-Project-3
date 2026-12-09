class Destination {
  final String id;
  final String name;
  final String country;
  final double latitude;
  final double longitude;
  final String xoteloLocationKey;

/// Represents a travel destination with associated metadata.
  const Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.xoteloLocationKey,
  });

/// Checks if the destination has a valid Xotelo location key.
  bool get hasLocationKey =>
      xoteloLocationKey.isNotEmpty &&
      !xoteloLocationKey.startsWith('REPLACE_WITH_');

  /// Converts the destination to a JSON object suitable for public consumption.
  Map<String, dynamic> toPublicJson({required bool openTripMapConfigured}) {
    return {
      'id': id,
      'name': name,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'attraction_search_configured': openTripMapConfigured,
      'hotel_search_configured': hasLocationKey,
    };
  }
}
