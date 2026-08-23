import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/food.dart';
import '../models/coupon.dart';
import '../data/mock_data.dart';

class CartProvider extends ChangeNotifier {
  String? _restaurantId;
  final List<CartItem> _items = [];
  Coupon? _appliedCoupon;
  String? _couponError;

  List<CartItem> get items => List.unmodifiable(_items);
  String? get restaurantId => _restaurantId;
  Coupon? get appliedCoupon => _appliedCoupon;
  String? get couponError => _couponError;
  bool get isEmpty => _items.isEmpty;
  int get itemCount => _items.fold(0, (sum, i) => sum + i.quantity);

  double get subtotal => _items.fold(0.0, (sum, i) => sum + i.subtotal);

  double get deliveryFee {
    if (_restaurantId == null) return 0;
    return MockData.restaurantById(_restaurantId!)?.deliveryFee ?? 0;
  }

  double get couponDiscount {
    if (_appliedCoupon == null) return 0;
    return _appliedCoupon!.calculateDiscount(subtotal);
  }

  double get grandTotal =>
      (subtotal + deliveryFee - couponDiscount).clamp(0, double.infinity);

  /// Returns an error message if adding is not allowed (different restaurant), else null.
  String? addToCart(FoodItem food, {int quantity = 1, String? note}) {
    if (_restaurantId != null && _restaurantId != food.restaurantId && _items.isNotEmpty) {
      return 'Your cart contains items from another restaurant. Clear cart to add from a new restaurant.';
    }
    _restaurantId = food.restaurantId;
    final existingIndex = _items.indexWhere((i) => i.food.id == food.id);
    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(food: food, quantity: quantity, note: note));
    }
    notifyListeners();
    return null;
  }

  void removeItem(String foodId) {
    _items.removeWhere((i) => i.food.id == foodId);
    if (_items.isEmpty) {
      _restaurantId = null;
      _appliedCoupon = null;
    }
    notifyListeners();
  }

  void increaseQuantity(String foodId) {
    final item = _items.firstWhere((i) => i.food.id == foodId);
    item.quantity++;
    notifyListeners();
  }

  void decreaseQuantity(String foodId) {
    final item = _items.firstWhere((i) => i.food.id == foodId);
    if (item.quantity <= 1) {
      removeItem(foodId);
    } else {
      item.quantity--;
      notifyListeners();
    }
  }

  String? applyCoupon(String code) {
    final matches = MockData.coupons.where(
      (c) => c.code.toUpperCase() == code.trim().toUpperCase(),
    );
    if (matches.isEmpty) {
      _couponError = 'Invalid coupon code';
      _appliedCoupon = null;
      notifyListeners();
      return _couponError;
    }
    final coupon = matches.first;
    final error = coupon.validate(subtotal);
    if (error != null) {
      _couponError = error;
      _appliedCoupon = null;
      notifyListeners();
      return error;
    }
    _appliedCoupon = coupon;
    _couponError = null;
    notifyListeners();
    return null;
  }

  void removeCoupon() {
    _appliedCoupon = null;
    _couponError = null;
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _restaurantId = null;
    _appliedCoupon = null;
    _couponError = null;
    notifyListeners();
  }
}
