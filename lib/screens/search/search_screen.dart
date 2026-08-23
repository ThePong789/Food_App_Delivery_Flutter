import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/restaurant_card.dart';
import '../../widgets/food_card.dart';
import '../../widgets/empty_state.dart';
import '../restaurant/restaurant_detail_screen.dart';
import '../food/food_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RestaurantProvider>();
    final favorites = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: false,
          decoration: const InputDecoration(border: InputBorder.none, hintText: 'Search restaurant or food...'),
          onChanged: (value) => context.read<RestaurantProvider>().setQuery(value),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () => _showFilterSheet(context, provider)),
        ],
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(labelColor: AppColors.primary, tabs: [Tab(text: 'Restaurants'), Tab(text: 'Foods')]),
            Expanded(
              child: TabBarView(
                children: [
                  provider.filteredRestaurants.isEmpty
                      ? const EmptyState(icon: Icons.search_off, title: 'No results', message: 'Try a different search term.')
                      : ListView(
                          padding: const EdgeInsets.all(16),
                          children: provider.filteredRestaurants
                              .map((r) => RestaurantCard(
                                    restaurant: r,
                                    isFavorite: favorites.isRestaurantFavorite(r.id),
                                    onFavoriteToggle: () => context.read<FavoriteProvider>().toggleRestaurant(r.id),
                                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => RestaurantDetailScreen(restaurantId: r.id))),
                                  ))
                              .toList(),
                        ),
                  provider.filteredFoods.isEmpty
                      ? const EmptyState(icon: Icons.search_off, title: 'No results', message: 'Try a different search term.')
                      : GridView.builder(
                          padding: const EdgeInsets.all(16),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.8,
                          ),
                          itemCount: provider.filteredFoods.length,
                          itemBuilder: (context, index) {
                            final food = provider.filteredFoods[index];
                            return FoodCard(
                              food: food,
                              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => FoodDetailScreen(foodId: food.id))),
                            );
                          },
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterSheet(BuildContext context, RestaurantProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Filters', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  const Text('Category', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: provider.allCategories.map((c) {
                      final selected = provider.categoryFilter == c;
                      return ChoiceChip(
                        label: Text(c),
                        selected: selected,
                        onSelected: (_) {
                          provider.setCategoryFilter(selected ? null : c);
                          setModalState(() {});
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text('Sort by', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(label: const Text('Popular'), selected: provider.sort == SortOption.popular, onSelected: (_) { provider.setSort(SortOption.popular); setModalState((){}); }),
                      ChoiceChip(label: const Text('Rating'), selected: provider.sort == SortOption.ratingHigh, onSelected: (_) { provider.setSort(SortOption.ratingHigh); setModalState((){}); }),
                      ChoiceChip(label: const Text('Price: Low to High'), selected: provider.sort == SortOption.priceLow, onSelected: (_) { provider.setSort(SortOption.priceLow); setModalState((){}); }),
                      ChoiceChip(label: const Text('Price: High to Low'), selected: provider.sort == SortOption.priceHigh, onSelected: (_) { provider.setSort(SortOption.priceHigh); setModalState((){}); }),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () { provider.resetFilters(); setModalState((){}); },
                    child: const Text('Reset Filters'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
