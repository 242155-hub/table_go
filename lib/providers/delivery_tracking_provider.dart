import 'dart:async';

import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class DeliveryTrackingProvider with ChangeNotifier {
  final Distance _distance = const Distance();

  final LatLng restaurantLocation = const LatLng(31.5326, 35.0998);
  final LatLng customerLocation = const LatLng(31.5298, 35.0955);

  LatLng driverLocation = const LatLng(31.5326, 35.0998);

  Timer? _timer;
  int _currentIndex = 0;

  final List<LatLng> routePoints = const [
    LatLng(31.5326, 35.0998),
    LatLng(31.5321, 35.0988),
    LatLng(31.5315, 35.0978),
    LatLng(31.5310, 35.0968),
    LatLng(31.5304, 35.0960),
    LatLng(31.5298, 35.0955),
  ];

  double get remainingDistanceKm {
    final meters = _distance(
      driverLocation,
      customerLocation,
    );

    return meters / 1000;
  }

  int get etaMinutes {
    final km = remainingDistanceKm;

    if (km <= 0.05) return 1;

    return (km / 0.45 * 3).ceil();
  }

  bool get arrived {
    return _currentIndex >= routePoints.length - 1;
  }

  void startTracking() {
    _timer?.cancel();

    _currentIndex = 0;
    driverLocation = routePoints.first;
    notifyListeners();

    _timer = Timer.periodic(
      const Duration(seconds: 2),
          (timer) {
        if (_currentIndex < routePoints.length - 1) {
          _currentIndex++;
          driverLocation = routePoints[_currentIndex];
          notifyListeners();
        } else {
          timer.cancel();
        }
      },
    );
  }

  void resetTracking() {
    _timer?.cancel();
    _currentIndex = 0;
    driverLocation = routePoints.first;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}