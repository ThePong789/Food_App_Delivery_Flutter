import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../cart/cart_screen.dart';

class FoodDetailScreen extends StatefulWidget {
  final String foodId;
  const FoodDetailScreen({super.key, required this.foodId});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  int _quantity = 1;
  final _noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RestaurantProvider>();
    final favorites = context.watch<FavoriteProvider>();
    final food = provider.allFoods.where((f) => f.id == widget.foodId).firstOrNull;

    if (food == null) {
      return const Scaffold(body: Center(child: Text('Food not found')));
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            actions: [
              IconButton(
                icon: Icon(
                  favorites.isFoodFavorite(food.id) ? Icons.favorite : Icons.favorite_border,
                  color: favorites.isFoodFavorite(food.id) ? AppColors.primary : null,
                ),
                onPressed: () => context.read<FavoriteProvider>().toggleFood(food.id),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(food.image, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: Colors.grey.shade200)),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(food.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          const SizedBox(width: 4),
                          Text('${food.rating}'),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('\$${food.finalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      if (food.hasDiscount) ...[
                        const SizedBox(width: 8),
                        Text('\$${food.price.toStringAsFixed(2)}',
                            style: const TextStyle(decoration: TextDecoration.lineThrough, color: AppColors.textGrey)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: AppColors.danger.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                          child: Text('-${food.discount.toInt()}%', style: const TextStyle(color: AppColors.danger, fontSize: 12)),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(food.description, style: const TextStyle(color: AppColors.textGrey, height: 1.4)),
                  const SizedBox(height: 20),
                  const Text('Note for restaurant (optional)', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _noteController,
                    maxLines: 2,
                    decoration: const InputDecoration(hintText: 'E.g. less spicy, no onions...'),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Quantity', style: TextStyle(fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          _qtyButton(Icons.remove, () {
                            if (_quantity > 1) setState(() => _quantity--);
                          }),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text('$_quantity', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                          _qtyButton(Icons.add, () => setState(() => _quantity++)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomButton(
            label: food.isAvailable
                ? 'Add to Cart · \$${(food.finalPrice * _quantity).toStringAsFixed(2)}'
                : 'Currently unavailable',
            onPressed: food.isAvailable
                ? () {
                    final error = context.read<CartProvider>().addToCart(
                          food,
                          quantity: _quantity,
                          note: _noteController.text.isEmpty ? null : _noteController.text,
                        );
                    if (error != null) {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Different restaurant'),
                          content: Text(error),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                            TextButton(
                              onPressed: () {
                                context.read<CartProvider>().clearCart();
                                context.read<CartProvider>().addToCart(food, quantity: _quantity);
                                Navigator.pop(context);
                              },
                              child: const Text('Clear cart & add'),
                            ),
                          ],
                        ),
                      );
                    } else {
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen()));
                    }
                  }
                : null,
          ),
        ),
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.grey.shade200, shape: BoxShape.circle),
        child: Icon(icon, size: 18),
      ),
    );
  }
}

extension FirstOrNullExt<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
