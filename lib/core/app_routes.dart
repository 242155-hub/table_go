import 'package:flutter/material.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';

import '../screens/customer/restaurants_screen.dart';
import '../screens/customer/restaurant_menu_screen.dart';
import '../screens/customer/cart_screen.dart';
import '../screens/customer/checkout_screen.dart';
import '../screens/customer/payment_screen.dart';
import '../screens/customer/order_tracking_screen.dart';
import '../screens/customer/qr_scanner_screen.dart';
import '../screens/customer/profile_screen.dart';
import '../screens/customer/rating_screen.dart';
import '../screens/customer/customer_notifications_screen.dart';
import '../screens/customer/restaurants_map_screen.dart';

import '../screens/delivery/delivery_dashboard_screen.dart';
import '../screens/delivery/delivery_notifications_screen.dart';

import '../screens/main_screen.dart';
import '../screens/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';

  static const restaurants =
      '/restaurants';

  static const menu = '/menu';

  static const cart = '/cart';

  static const checkout =
      '/checkout';

  static const payment = '/payment';

  static const tracking =
      '/tracking';

  static const qrScanner =
      '/qr-scanner';

  static const profile =
      '/profile';

  static const rating = '/rating';

  static const main = '/main';

  static const delivery =
      '/delivery';

  static const restaurantsMap =
      '/restaurants-map';

  static const customerNotifications =
      '/customer-notifications';

  static const deliveryNotifications =
      '/delivery-notifications';

  static Map<String, WidgetBuilder>
  routes = {
    splash: (_) =>
    const SplashScreen(),

    login: (_) =>
    const LoginScreen(),

    register: (_) =>
    const RegisterScreen(),

    restaurants: (_) =>
    const RestaurantsScreen(),

    menu: (_) =>
    const RestaurantMenuScreen(),

    cart: (_) => const CartScreen(),

    checkout: (_) =>
    const CheckoutScreen(),

    payment: (_) =>
    const PaymentScreen(),

    tracking: (_) =>
    const OrderTrackingScreen(),

    qrScanner: (_) =>
    const QrScannerScreen(),

    profile: (_) =>
    const ProfileScreen(),

    rating: (_) =>
    const RatingScreen(),

    main: (_) => const MainScreen(),

    delivery: (_) =>
    const DeliveryDashboardScreen(),

    customerNotifications: (_) =>
    const CustomerNotificationsScreen(),

    deliveryNotifications: (_) =>
    const DeliveryNotificationsScreen(),

    restaurantsMap: (_) =>
    const RestaurantsMapScreen(),
  };
}