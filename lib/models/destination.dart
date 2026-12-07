class Destination {
  final String city;
  final String country;
  final String description;
  final String? imageAsset;


  const Destination({
  required this.city,
  required this.country,
  required this.description,
  this.imageAsset
});

}