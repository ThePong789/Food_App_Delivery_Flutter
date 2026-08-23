import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/restaurant_card.dart';
import '../../widgets/food_card.dart';
import '../restaurant/restaurant_detail_screen.dart';
import '../restaurant/restaurant_list_screen.dart';
import '../food/food_detail_screen.dart';
import '../search/search_screen.dart';
import '../notification/notification_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _categoryIcons = {
    'Fast Food': Icons.lunch_dining,
    'Rice': Icons.rice_bowl,
    'Noodle': Icons.ramen_dining,
    'Drinks': Icons.local_drink,
    'Coffee': Icons.coffee,
    'Dessert': Icons.icecream,
  };

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final restaurantProvider = context.watch<RestaurantProvider>();
    final favorites = context.watch<FavoriteProvider>();

    final restaurants = restaurantProvider.restaurants;
    final popularFoods = [...restaurantProvider.allFoods]
      ..sort((a, b) => b.rating.compareTo(a.rating));
    final recommended = popularFoods.take(6).toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Deliver to', style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: AppColors.primary, size: 18),
                        const SizedBox(width: 4),
                        Text('Hi, ${auth.currentUser?.fullName.split(' ').first ?? 'Guest'}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const NotificationScreen()),
                  ),
                  icon: const Icon(Icons.notifications_none),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchScreen())),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: AppColors.textGrey),
                    SizedBox(width: 10),
                    Text('Search restaurant or food...', style: TextStyle(color: AppColors.textGrey)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryDark]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Weekend Promotion', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 4),
                        Text('Use code WELCOME10 for 10% off', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                  Icon(Icons.local_offer, color: Colors.white, size: 36),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('Categories', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            SizedBox(
              height: 90,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: _categoryIcons.entries.map((e) {
                  return GestureDetector(
                    onTap: () {
                      context.read<RestaurantProvider>().setCategoryFilter(e.key);
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RestaurantListScreen()));
                    },
                    child: Container(
                      width: 72,
                      margin: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: [
                          CircleAvatar(radius: 26, backgroundColor: Colors.white, child: Icon(e.value, color: AppColors.primary)),
                          const SizedBox(height: 6),
                          Text(e.key, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recommended for you', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 190,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: recommended.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final food = recommended[index];
                  return SizedBox(
                    width: 140,
                    child: FoodCard(
                      food: food,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => FoodDetailScreen(foodId: food.id)),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Featured Restaurants', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                TextButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RestaurantListScreen())),
                  child: const Text('See all'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...restaurants.map((r) => RestaurantCard(
                  restaurant: r,
                  isFavorite: favorites.isRestaurantFavorite(r.id),
                  onFavoriteToggle: () => context.read<FavoriteProvider>().toggleRestaurant(r.id),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => RestaurantDetailScreen(restaurantId: r.id)),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
