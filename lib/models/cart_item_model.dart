import 'meal_model.dart';

class CartItem {
  final Meal meal;
  int quantity;

  CartItem({
    required this.meal,
    this.quantity = 1,
  });

  double get total => meal.price * quantity;
}