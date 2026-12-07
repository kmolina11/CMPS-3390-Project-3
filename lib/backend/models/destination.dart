class Destination {
  final String city;
  final String country;
  final double latitude;
  final double longitude;

  final String xoteloLocationKey;

  const Destination({
    required this.city,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.xoteloLocationKey,
  });

  Map<String, dynamic> toJson() => {
        'city': city,
        'country': country,
        'latitude': latitude,
        'longitude': longitude,
      };
}
