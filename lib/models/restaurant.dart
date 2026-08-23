class Restaurant {
  final String id;
  final String name;
  final String logo;
  final String coverImage;
  final String address;
  final String openTime;
  final String closeTime;
  final double rating;
  final double deliveryFee;
  final int estimatedDeliveryTime; // minutes
  final bool isOpen;
  final List<String> categories;

  const Restaurant({
    required this.id,
    required this.name,
    required this.logo,
    required this.coverImage,
    required this.address,
    required this.openTime,
    required this.closeTime,
    required this.rating,
    required this.deliveryFee,
    required this.estimatedDeliveryTime,
    this.isOpen = true,
    this.categories = const [],
  });
}
