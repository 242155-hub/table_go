import 'package:flutter/material.dart';

import '../models/cart_item_model.dart';
import '../models/meal_model.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get totalPrice {
    double total = 0;

    for (final item in _items) {
      total += item.total;
    }

    return total;
  }

  void addToCart(Meal meal) {
    final index = _items.indexWhere((item) => item.meal.id == meal.id);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(meal: meal));
    }

    notifyListeners();
  }

  void removeFromCart(Meal meal) {
    _items.removeWhere((item) => item.meal.id == meal.id);
    notifyListeners();
  }

  void increase(Meal meal) {
    final index = _items.indexWhere((item) => item.meal.id == meal.id);

    if (index == -1) return;

    _items[index].quantity++;
    notifyListeners();
  }

  void decrease(Meal meal) {
    final index = _items.indexWhere((item) => item.meal.id == meal.id);

    if (index == -1) return;

    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }

    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}