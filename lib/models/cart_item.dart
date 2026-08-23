import 'food.dart';

class CartItem {
  final FoodItem food;
  int quantity;
  String? note;

  CartItem({required this.food, this.quantity = 1, this.note});

  double get subtotal => food.finalPrice * quantity;
}
