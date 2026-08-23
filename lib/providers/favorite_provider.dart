import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<String> _favoriteRestaurantIds = {};
  final Set<String> _favoriteFoodIds = {};

  Set<String> get favoriteRestaurantIds => _favoriteRestaurantIds;
  Set<String> get favoriteFoodIds => _favoriteFoodIds;

  bool isRestaurantFavorite(String id) => _favoriteRestaurantIds.contains(id);
  bool isFoodFavorite(String id) => _favoriteFoodIds.contains(id);

  void toggleRestaurant(String id) {
    if (_favoriteRestaurantIds.contains(id)) {
      _favoriteRestaurantIds.remove(id);
    } else {
      _favoriteRestaurantIds.add(id);
    }
    notifyListeners();
  }

  void toggleFood(String id) {
    if (_favoriteFoodIds.contains(id)) {
      _favoriteFoodIds.remove(id);
    } else {
      _favoriteFoodIds.add(id);
    }
    notifyListeners();
  }
}
