import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/restaurant.dart';
import '../models/food.dart';

enum SortOption { popular, ratingHigh, priceLow, priceHigh, nearest }

class RestaurantProvider extends ChangeNotifier {
  List<Restaurant> get restaurants => MockData.restaurants;
  List<FoodItem> get allFoods => MockData.foods;

  String _query = '';
  String? _categoryFilter;
  double _maxPrice = 100;
  double _minRating = 0;
  SortOption _sort = SortOption.popular;

  String get query => _query;
  String? get categoryFilter => _categoryFilter;
  SortOption get sort => _sort;

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategoryFilter(String? category) {
    _categoryFilter = category;
    notifyListeners();
  }

  void setPriceMax(double value) {
    _maxPrice = value;
    notifyListeners();
  }

  void setMinRating(double value) {
    _minRating = value;
    notifyListeners();
  }

  void setSort(SortOption option) {
    _sort = option;
    notifyListeners();
  }

  void resetFilters() {
    _query = '';
    _categoryFilter = null;
    _maxPrice = 100;
    _minRating = 0;
    _sort = SortOption.popular;
    notifyListeners();
  }

  List<Restaurant> get filteredRestaurants {
    var list = MockData.restaurants.where((r) {
      final matchesQuery = _query.isEmpty ||
          r.name.toLowerCase().contains(_query.toLowerCase());
      final matchesCategory =
          _categoryFilter == null || r.categories.contains(_categoryFilter);
      final matchesRating = r.rating >= _minRating;
      return matchesQuery && matchesCategory && matchesRating;
    }).toList();

    switch (_sort) {
      case SortOption.ratingHigh:
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.nearest:
        list.sort((a, b) => a.estimatedDeliveryTime.compareTo(b.estimatedDeliveryTime));
        break;
      default:
        break;
    }
    return list;
  }

  List<FoodItem> get filteredFoods {
    var list = MockData.foods.where((f) {
      final matchesQuery =
          _query.isEmpty || f.name.toLowerCase().contains(_query.toLowerCase());
      final matchesCategory =
          _categoryFilter == null || f.category == _categoryFilter;
      final matchesPrice = f.finalPrice <= _maxPrice;
      final matchesRating = f.rating >= _minRating;
      return matchesQuery && matchesCategory && matchesPrice && matchesRating;
    }).toList();

    switch (_sort) {
      case SortOption.ratingHigh:
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.priceLow:
        list.sort((a, b) => a.finalPrice.compareTo(b.finalPrice));
        break;
      case SortOption.priceHigh:
        list.sort((a, b) => b.finalPrice.compareTo(a.finalPrice));
        break;
      default:
        break;
    }
    return list;
  }

  List<FoodItem> foodsForRestaurant(String restaurantId) =>
      MockData.foodsForRestaurant(restaurantId);

  Restaurant? restaurantById(String id) => MockData.restaurantById(id);

  List<String> get allCategories {
    final set = <String>{};
    for (final f in MockData.foods) {
      set.add(f.category);
    }
    return set.toList()..sort();
  }
}
