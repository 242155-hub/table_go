import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_routes.dart';
import 'core/app_theme.dart';

import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';
import 'providers/table_provider.dart';
import 'providers/notification_provider.dart';
import 'providers/language_provider.dart';
import 'providers/delivery_language_provider.dart';
import 'providers/delivery_tracking_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => OrderProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => TableProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => NotificationProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => LanguageProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              DeliveryLanguageProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => DeliveryTrackingProvider(),
        ),
      ],
      child: const TableGoApp(),
    ),
  );
}

class TableGoApp extends StatelessWidget {
  const TableGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder:
          (
          context,
          languageProvider,
          child,
          ) {
        return Directionality(
          textDirection:
          languageProvider
              .textDirection,
          child: MaterialApp(
            debugShowCheckedModeBanner:
            false,
            title: 'Table Go',
            theme: AppTheme.lightTheme,
            initialRoute:
            AppRoutes.splash,
            routes: AppRoutes.routes,
          ),
        );
      },
    );
  }
}