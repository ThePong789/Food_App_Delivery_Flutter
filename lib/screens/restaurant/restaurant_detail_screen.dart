import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/cart_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/food_card.dart';
import '../food/food_detail_screen.dart';
import '../cart/cart_screen.dart';

class RestaurantDetailScreen extends StatelessWidget {
  final String restaurantId;
  const RestaurantDetailScreen({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RestaurantProvider>();
    final favorites = context.watch<FavoriteProvider>();
    final cart = context.watch<CartProvider>();
    final restaurant = provider.restaurantById(restaurantId);
    final foods = provider.foodsForRestaurant(restaurantId);

    if (restaurant == null) {
      return const Scaffold(body: Center(child: Text('Restaurant not found')));
    }

    final categories = foods.map((f) => f.category).toSet().toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            actions: [
              IconButton(
                icon: Icon(
                  favorites.isRestaurantFavorite(restaurant.id) ? Icons.favorite : Icons.favorite_border,
                  color: favorites.isRestaurantFavorite(restaurant.id) ? AppColors.primary : null,
                ),
                onPressed: () => context.read<FavoriteProvider>().toggleRestaurant(restaurant.id),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(restaurant.coverImage, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: Colors.grey.shade200)),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(restaurant.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(restaurant.categories.join(' • '), style: const TextStyle(color: AppColors.textGrey)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      _infoChip(Icons.star, '${restaurant.rating}', Colors.amber),
                      _infoChip(Icons.timer_outlined, '${restaurant.estimatedDeliveryTime} min', AppColors.textGrey),
                      _infoChip(Icons.delivery_dining, '\$${restaurant.deliveryFee.toStringAsFixed(2)}', AppColors.textGrey),
                      _infoChip(Icons.access_time, '${restaurant.openTime} - ${restaurant.closeTime}', AppColors.textGrey),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16, color: AppColors.textGrey),
                      const SizedBox(width: 4),
                      Expanded(child: Text(restaurant.address, style: const TextStyle(color: AppColors.textGrey, fontSize: 13))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Menu', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          for (final category in categories) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Text(category, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: AppColors.primary)),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final food = foods.where((f) => f.category == category).toList()[index];
                    return FoodCard(
                      food: food,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => FoodDetailScreen(foodId: food.id)),
                      ),
                      onAdd: () {
                        final error = context.read<CartProvider>().addToCart(food);
                        if (error != null) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${food.name} added to cart'), duration: const Duration(seconds: 1)),
                          );
                        }
                      },
                    );
                  },
                  childCount: foods.where((f) => f.category == category).length,
                ),
              ),
            ),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 90)),
        ],
      ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen())),
                  icon: const Icon(Icons.shopping_cart),
                  label: Text('View Cart (${cart.itemCount}) · \$${cart.grandTotal.toStringAsFixed(2)}'),
                ),
              ),
            ),
    );
  }

  Widget _infoChip(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}
