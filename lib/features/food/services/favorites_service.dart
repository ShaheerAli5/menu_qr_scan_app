import 'package:flutter/material.dart';
import '../../../models/food_model.dart';

class FavoritesService extends ChangeNotifier {
  final List<FoodItem> _favorites = [];

  List<FoodItem> get favorites => [..._favorites];

  bool isFavorite(String foodId) {
    return _favorites.any((item) => item.id == foodId);
  }

  void toggleFavorite(FoodItem foodItem) {
    final index = _favorites.indexWhere((item) => item.id == foodItem.id);
    if (index >= 0) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(foodItem);
    }
    notifyListeners();
  }
}
