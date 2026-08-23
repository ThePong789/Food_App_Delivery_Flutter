import 'address.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  readyForPickup,
  onDelivery,
  delivered,
  cancelled,
}

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.readyForPickup:
        return 'Ready for Pickup';
      case OrderStatus.onDelivery:
        return 'On Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class OrderItemEntry {
  final String foodId;
  final String foodName;
  final String image;
  final double price;
  final int quantity;

  const OrderItemEntry({
    required this.foodId,
    required this.foodName,
    required this.image,
    required this.price,
    required this.quantity,
  });

  double get subtotal => price * quantity;
}

class FoodOrder {
  final String id;
  final DateTime orderDate;
  final String restaurantId;
  final String restaurantName;
  final String restaurantLogo;
  final List<OrderItemEntry> items;
  final double subtotal;
  final double deliveryFee;
  final double discount;
  final double total;
  final String paymentMethod;
  final DeliveryAddress deliveryAddress;
  final String? note;
  OrderStatus status;

  FoodOrder({
    required this.id,
    required this.orderDate,
    required this.restaurantId,
    required this.restaurantName,
    required this.restaurantLogo,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.discount,
    required this.total,
    required this.paymentMethod,
    required this.deliveryAddress,
    this.note,
    this.status = OrderStatus.pending,
  });
}
