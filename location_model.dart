class LocationModel {
  final String id;
  final String title;
  final String subtitle;
  final String category; // home, work, recent, popular
  final double lat;
  final double lng;

  LocationModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.lat,
    required this.lng,
  });
}