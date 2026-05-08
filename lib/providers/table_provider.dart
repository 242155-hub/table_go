import 'package:flutter/material.dart';

class TableProvider extends ChangeNotifier {
  int? restaurantId;
  int? tableNumber;

  void setTable({
    required int restaurantId,
    required int tableNumber,
  }) {
    this.restaurantId = restaurantId;
    this.tableNumber = tableNumber;

    notifyListeners();
  }

  void clear() {
    restaurantId = null;
    tableNumber = null;
    notifyListeners();
  }
}