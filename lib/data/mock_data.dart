import '../models/restaurant.dart';
import '../models/food.dart';
import '../models/coupon.dart';

class MockData {
  static String _img(String seed, {int w = 500, int h = 350}) =>
      'https://picsum.photos/seed/$seed/$w/$h';

  static final List<Restaurant> restaurants = [
    Restaurant(
      id: 'r1',
      name: 'Golden Rice Corner',
      logo: _img('goldenrice-logo', w: 120, h: 120),
      coverImage: _img('goldenrice-cover'),
      address: 'St. 271, Phnom Penh',
      openTime: '07:00',
      closeTime: '21:00',
      rating: 4.6,
      deliveryFee: 1.5,
      estimatedDeliveryTime: 25,
      categories: const ['Rice', 'Fast Food'],
    ),
    Restaurant(
      id: 'r2',
      name: 'Khmer Noodle House',
      logo: _img('noodlehouse-logo', w: 120, h: 120),
      coverImage: _img('noodlehouse-cover'),
      address: 'St. 63, Phnom Penh',
      openTime: '06:30',
      closeTime: '20:00',
      rating: 4.4,
      deliveryFee: 1.0,
      estimatedDeliveryTime: 20,
      categories: const ['Noodle', 'Soup'],
    ),
    Restaurant(
      id: 'r3',
      name: 'Sunrise Coffee & Bakery',
      logo: _img('sunrise-logo', w: 120, h: 120),
      coverImage: _img('sunrise-cover'),
      address: 'St. 51, Phnom Penh',
      openTime: '06:00',
      closeTime: '22:00',
      rating: 4.8,
      deliveryFee: 1.2,
      estimatedDeliveryTime: 15,
      categories: const ['Coffee', 'Dessert'],
    ),
    Restaurant(
      id: 'r4',
      name: 'Mekong Grill BBQ',
      logo: _img('mekonggrill-logo', w: 120, h: 120),
      coverImage: _img('mekonggrill-cover'),
      address: 'St. 128, Phnom Penh',
      openTime: '10:00',
      closeTime: '23:00',
      rating: 4.5,
      deliveryFee: 2.0,
      estimatedDeliveryTime: 35,
      categories: const ['Fast Food', 'Drinks'],
    ),
    Restaurant(
      id: 'r5',
      name: 'Fresh Juice Bar',
      logo: _img('juicebar-logo', w: 120, h: 120),
      coverImage: _img('juicebar-cover'),
      address: 'St. 310, Phnom Penh',
      openTime: '07:30',
      closeTime: '19:00',
      rating: 4.3,
      deliveryFee: 0.8,
      estimatedDeliveryTime: 15,
      categories: const ['Drinks', 'Dessert'],
    ),
  ];

  static final List<FoodItem> foods = [
    // r1 - Golden Rice Corner
    FoodItem(id: 'f1', restaurantId: 'r1', name: 'Fried Rice with Chicken', image: _img('food1'), description: 'Classic Khmer fried rice topped with grilled chicken and fresh vegetables.', price: 3.50, discount: 10, category: 'Rice', rating: 4.6),
    FoodItem(id: 'f2', restaurantId: 'r1', name: 'Pork Curry Rice', image: _img('food2'), description: 'Tender pork simmered in a rich Khmer curry, served with steamed rice.', price: 4.00, category: 'Rice', rating: 4.5),
    FoodItem(id: 'f3', restaurantId: 'r1', name: 'Fish Amok Rice Set', image: _img('food3'), description: 'Traditional Cambodian steamed fish curry served with jasmine rice.', price: 4.50, discount: 15, category: 'Rice', rating: 4.9),
    // r2 - Khmer Noodle House
    FoodItem(id: 'f4', restaurantId: 'r2', name: 'Beef Kuy Teav', image: _img('food4'), description: 'Rice noodle soup with slow-cooked beef broth, herbs and bean sprouts.', price: 3.00, category: 'Noodle', rating: 4.4),
    FoodItem(id: 'f5', restaurantId: 'r2', name: 'Pork Noodle Soup', image: _img('food5'), description: 'Warm noodle soup with minced pork and crispy garlic.', price: 2.80, discount: 5, category: 'Noodle', rating: 4.3),
    FoodItem(id: 'f6', restaurantId: 'r2', name: 'Stir-fried Noodle', image: _img('food6'), description: 'Wok-fried noodles with mixed vegetables and egg.', price: 3.20, category: 'Noodle', rating: 4.2),
    // r3 - Sunrise Coffee & Bakery
    FoodItem(id: 'f7', restaurantId: 'r3', name: 'Iced Khmer Coffee', image: _img('food7'), description: 'Strong Cambodian coffee with condensed milk over ice.', price: 1.75, category: 'Coffee', rating: 4.8),
    FoodItem(id: 'f8', restaurantId: 'r3', name: 'Cappuccino', image: _img('food8'), description: 'Espresso topped with steamed milk foam.', price: 2.25, discount: 10, category: 'Coffee', rating: 4.6),
    FoodItem(id: 'f9', restaurantId: 'r3', name: 'Chocolate Croissant', image: _img('food9'), description: 'Buttery croissant filled with rich chocolate.', price: 1.90, category: 'Dessert', rating: 4.7),
    // r4 - Mekong Grill BBQ
    FoodItem(id: 'f10', restaurantId: 'r4', name: 'Grilled Pork Skewers', image: _img('food10'), description: 'Marinated pork skewers grilled over charcoal.', price: 4.20, category: 'Fast Food', rating: 4.5),
    FoodItem(id: 'f11', restaurantId: 'r4', name: 'BBQ Chicken Wings', image: _img('food11'), description: 'Smoky grilled chicken wings with dipping sauce.', price: 4.80, discount: 20, category: 'Fast Food', rating: 4.6),
    FoodItem(id: 'f12', restaurantId: 'r4', name: 'Iced Lemon Tea', image: _img('food12'), description: 'Refreshing iced tea with fresh lemon.', price: 1.50, category: 'Drinks', rating: 4.1),
    // r5 - Fresh Juice Bar
    FoodItem(id: 'f13', restaurantId: 'r5', name: 'Mango Smoothie', image: _img('food13'), description: 'Fresh mango blended into a creamy smoothie.', price: 2.50, category: 'Drinks', rating: 4.4),
    FoodItem(id: 'f14', restaurantId: 'r5', name: 'Avocado Shake', image: _img('food14'), description: 'Creamy avocado shake with a hint of condensed milk.', price: 2.75, discount: 10, category: 'Drinks', rating: 4.5),
    FoodItem(id: 'f15', restaurantId: 'r5', name: 'Fruit Cup', image: _img('food15'), description: 'A mix of fresh seasonal fruits.', price: 2.00, category: 'Dessert', rating: 4.3),
  ];

  static final List<Coupon> coupons = [
    Coupon(
      code: 'WELCOME10',
      discountType: 'percent',
      discountValue: 10,
      minimumOrderAmount: 3,
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now().add(const Duration(days: 60)),
    ),
    Coupon(
      code: 'SAVE2',
      discountType: 'fixed',
      discountValue: 2,
      minimumOrderAmount: 8,
      startDate: DateTime.now().subtract(const Duration(days: 10)),
      endDate: DateTime.now().add(const Duration(days: 20)),
    ),
    Coupon(
      code: 'EXPIRED5',
      discountType: 'fixed',
      discountValue: 5,
      minimumOrderAmount: 5,
      startDate: DateTime.now().subtract(const Duration(days: 60)),
      endDate: DateTime.now().subtract(const Duration(days: 30)),
    ),
  ];

  static List<FoodItem> foodsForRestaurant(String restaurantId) =>
      foods.where((f) => f.restaurantId == restaurantId).toList();

  static Restaurant? restaurantById(String id) {
    try {
      return restaurants.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  static FoodItem? foodById(String id) {
    try {
      return foods.firstWhere((f) => f.id == id);
    } catch (_) {
      return null;
    }
  }
}
