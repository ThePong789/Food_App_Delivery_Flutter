import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/restaurant_card.dart';
import '../../widgets/empty_state.dart';
import 'restaurant_detail_screen.dart';

class RestaurantListScreen extends StatelessWidget {
  const RestaurantListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RestaurantProvider>();
    final favorites = context.watch<FavoriteProvider>();
    final list = provider.filteredRestaurants;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurants'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: () => _showSortSheet(context, provider),
          ),
        ],
      ),
      body: Column(
        children: [
          if (provider.categoryFilter != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Chip(
                  label: Text('Category: ${provider.categoryFilter}'),
                  onDeleted: () => provider.setCategoryFilter(null),
                ),
              ),
            ),
          Expanded(
            child: list.isEmpty
                ? const EmptyState(icon: Icons.storefront, title: 'No restaurants found', message: 'Try adjusting your filters or search term.')
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: list
                        .map((r) => RestaurantCard(
                              restaurant: r,
                              isFavorite: favorites.isRestaurantFavorite(r.id),
                              onFavoriteToggle: () => context.read<FavoriteProvider>().toggleRestaurant(r.id),
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => RestaurantDetailScreen(restaurantId: r.id)),
                              ),
                            ))
                        .toList(),
                  ),
          ),
        ],
      ),
    );
  }

  void _showSortSheet(BuildContext context, RestaurantProvider provider) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Sort by', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            ListTile(title: const Text('Popular'), onTap: () { provider.setSort(SortOption.popular); Navigator.pop(context); }),
            ListTile(title: const Text('Rating'), onTap: () { provider.setSort(SortOption.ratingHigh); Navigator.pop(context); }),
            ListTile(title: const Text('Nearest / Fastest delivery'), onTap: () { provider.setSort(SortOption.nearest); Navigator.pop(context); }),
          ],
        ),
      ),
    );
  }
}
