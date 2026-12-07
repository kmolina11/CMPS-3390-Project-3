/// A destination that the Surprise Me! feature can select.
class Destination {
  final String id;
  final String name;
  final String country;
  final String xoteloLocationKey;

  const Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.xoteloLocationKey,
  });

  bool get hasLocationKey =>
      xoteloLocationKey.isNotEmpty &&
      !xoteloLocationKey.startsWith('REPLACE_WITH_');

  Map<String, dynamic> toPublicJson() {
    return {
      'id': id,
      'name': name,
      'country': country,
      'hotel_search_configured': hasLocationKey,
    };
  }
}
