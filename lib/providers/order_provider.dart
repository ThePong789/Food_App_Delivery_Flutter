import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cart_item.dart';
import '../models/address.dart';
import '../data/mock_data.dart';

class OrderProvider extends ChangeNotifier {
  final List<FoodOrder> _orders = [];

  List<FoodOrder> get orders => List.unmodifiable(_orders.reversed);

  List<FoodOrder> get activeOrders => orders
      .where((o) => o.status != OrderStatus.delivered && o.status != OrderStatus.cancelled)
      .toList();

  List<FoodOrder> get completedOrders =>
      orders.where((o) => o.status == OrderStatus.delivered).toList();

  List<FoodOrder> get cancelledOrders =>
      orders.where((o) => o.status == OrderStatus.cancelled).toList();

  double get totalSpending =>
      completedOrders.fold(0.0, (sum, o) => sum + o.total);

  FoodOrder placeOrder({
    required List<CartItem> items,
    required String restaurantId,
    required double subtotal,
    required double deliveryFee,
    required double discount,
    required double total,
    required String paymentMethod,
    required DeliveryAddress deliveryAddress,
    String? note,
  }) {
    final restaurant = MockData.restaurantById(restaurantId);
    final order = FoodOrder(
      id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
      orderDate: DateTime.now(),
      restaurantId: restaurantId,
      restaurantName: restaurant?.name ?? 'Restaurant',
      restaurantLogo: restaurant?.logo ?? '',
      items: items
          .map((i) => OrderItemEntry(
                foodId: i.food.id,
                foodName: i.food.name,
                image: i.food.image,
                price: i.food.finalPrice,
                quantity: i.quantity,
              ))
          .toList(),
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      discount: discount,
      total: total,
      paymentMethod: paymentMethod,
      deliveryAddress: deliveryAddress,
      note: note,
    );
    _orders.add(order);
    notifyListeners();
    return order;
  }

  FoodOrder? getById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }

  void updateStatus(String orderId, OrderStatus status) {
    final order = getById(orderId);
    if (order != null) {
      order.status = status;
      notifyListeners();
    }
  }

  /// Simulates order progressing to the next status (used by tracking screen demo).
  void advanceStatus(String orderId) {
    final order = getById(orderId);
    if (order == null) return;
    const flow = [
      OrderStatus.pending,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.readyForPickup,
      OrderStatus.onDelivery,
      OrderStatus.delivered,
    ];
    final currentIndex = flow.indexOf(order.status);
    if (currentIndex >= 0 && currentIndex < flow.length - 1) {
      order.status = flow[currentIndex + 1];
      notifyListeners();
    }
  }

  void cancelOrder(String orderId) {
    updateStatus(orderId, OrderStatus.cancelled);
  }

  // --- Simple report/dashboard helpers (Admin prototype) ---
  int get totalOrdersCount => _orders.length;

  Map<String, int> get popularFoodCount {
    final map = <String, int>{};
    for (final o in _orders) {
      for (final item in o.items) {
        map[item.foodName] = (map[item.foodName] ?? 0) + item.quantity;
      }
    }
    return map;
  }

  Map<String, double> get salesByRestaurant {
    final map = <String, double>{};
    for (final o in _orders) {
      if (o.status == OrderStatus.cancelled) continue;
      map[o.restaurantName] = (map[o.restaurantName] ?? 0) + o.total;
    }
    return map;
  }
}
