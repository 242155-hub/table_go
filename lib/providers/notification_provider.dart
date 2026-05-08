import 'package:flutter/material.dart';

class AppNotification {
  final String title;
  final String body;
  final DateTime time;

  AppNotification({
    required this.title,
    required this.body,
    required this.time,
  });
}

class NotificationProvider with ChangeNotifier {
  final List<AppNotification> _customerNotifications = [];
  final List<AppNotification> _deliveryNotifications = [];

  List<AppNotification> get customerNotifications => _customerNotifications;
  List<AppNotification> get deliveryNotifications => _deliveryNotifications;

  void addCustomerNotification({
    required String title,
    required String body,
  }) {
    _customerNotifications.insert(
      0,
      AppNotification(
        title: title,
        body: body,
        time: DateTime.now(),
      ),
    );

    notifyListeners();
  }

  void addDeliveryNotification({
    required String title,
    required String body,
  }) {
    _deliveryNotifications.insert(
      0,
      AppNotification(
        title: title,
        body: body,
        time: DateTime.now(),
      ),
    );

    notifyListeners();
  }

  void clearCustomerNotifications() {
    _customerNotifications.clear();
    notifyListeners();
  }

  void clearDeliveryNotifications() {
    _deliveryNotifications.clear();
    notifyListeners();
  }
}