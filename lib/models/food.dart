class FoodItem {
  final String id;
  final String restaurantId;
  final String name;
  final String image;
  final String description;
  final double price;
  final double discount; // percentage 0-100
  final String category;
  final bool isAvailable;
  final double rating;

  const FoodItem({
    required this.id,
    required this.restaurantId,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
    this.discount = 0,
    required this.category,
    this.isAvailable = true,
    this.rating = 4.5,
  });

  double get finalPrice => price - (price * discount / 100);
  bool get hasDiscount => discount > 0;
}
