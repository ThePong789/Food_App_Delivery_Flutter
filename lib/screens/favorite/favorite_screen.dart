import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../widgets/restaurant_card.dart';
import '../../widgets/food_card.dart';
import '../../widgets/empty_state.dart';
import '../restaurant/restaurant_detail_screen.dart';
import '../food/food_detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoriteProvider>();
    final restaurantProvider = context.watch<RestaurantProvider>();

    final favRestaurants = restaurantProvider.restaurants
        .where((r) => favorites.isRestaurantFavorite(r.id))
        .toList();
    final favFoods = restaurantProvider.allFoods
        .where((f) => favorites.isFoodFavorite(f.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Theme.of(context).colorScheme.primary,
          tabs: const [Tab(text: 'Restaurants'), Tab(text: 'Foods')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          favRestaurants.isEmpty
              ? const EmptyState(icon: Icons.storefront_outlined, title: 'No favorite restaurants', message: 'Tap the heart icon on a restaurant to save it here.')
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: favRestaurants
                      .map((r) => RestaurantCard(
                            restaurant: r,
                            isFavorite: true,
                            onFavoriteToggle: () => context.read<FavoriteProvider>().toggleRestaurant(r.id),
                            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => RestaurantDetailScreen(restaurantId: r.id))),
                          ))
                      .toList(),
                ),
          favFoods.isEmpty
              ? const EmptyState(icon: Icons.fastfood_outlined, title: 'No favorite foods', message: 'Tap the heart icon on a food item to save it here.')
              : GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: favFoods.length,
                  itemBuilder: (context, index) {
                    final food = favFoods[index];
                    return FoodCard(
                      food: food,
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => FoodDetailScreen(foodId: food.id))),
                    );
                  },
                ),
        ],
      ),
    );
  }
}
