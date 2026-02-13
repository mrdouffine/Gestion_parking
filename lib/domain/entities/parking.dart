class Parking {
  final String id;
  final String name;
  final String address;
  final double pricePerHour;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isAssetImage;
  final bool isOpen;
  final String statusText;
  final String distance;
  final List<String> services;
  final String description;
  final double latitude;
  final double longitude;

  const Parking({
    required this.id,
    required this.name,
    required this.address,
    required this.pricePerHour,
    required this.rating,
    this.reviewCount = 0,
    required this.imageUrl,
    this.isAssetImage = false,
    this.isOpen = true,
    this.statusText = 'Ouvert',
    required this.distance,
    this.services = const [],
    this.description = '',
    required this.latitude,
    required this.longitude,
  });
}
