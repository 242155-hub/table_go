import 'dart:async';
import 'package:flutter/material.dart';
import '../models/order_model.dart';


class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [];

  int currentStep = 0;
  Timer? _timer;

  final List<String> steps = [
    'Order Confirmed',
    'Preparing',
    'Out for Delivery',
    'Delivered',
  ];

  List<Order> get orders => _orders;

  void addOrder(Order order) {
    _orders.insert(0, order);

    debugPrint('🔔 New Order Received');

    reset();
    startTracking();
    notifyListeners();
  }

  void markAsCompleted(String id) {
    final index = _orders.indexWhere((order) => order.id == id);

    if (index == -1) return;

    final oldOrder = _orders[index];

    _orders[index] = Order(
      id: oldOrder.id,
      items: oldOrder.items,
      total: oldOrder.total,
      isTableOrder: oldOrder.isTableOrder,
      tableNumber: oldOrder.tableNumber,
      address: oldOrder.address,
      status: 'completed',
      completedAt: DateTime.now(),
    );

    notifyListeners();
  }

  void removeExpiredOrders() {
    final now = DateTime.now();

    _orders.removeWhere((order) {
      if (order.completedAt == null) return false;

      return now.difference(order.completedAt!).inHours >= 24;
    });

    notifyListeners();
  }

  void removeOrder(String id) {
    _orders.removeWhere((order) => order.id == id);
    notifyListeners();
  }

  void clearOrders() {
    _orders.clear();
    notifyListeners();
  }

  void startTracking() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (currentStep < steps.length - 1) {
        currentStep++;
        notifyListeners();
      } else {
        timer.cancel();
      }
    });
  }

  void reset() {
    _timer?.cancel();
    currentStep = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}