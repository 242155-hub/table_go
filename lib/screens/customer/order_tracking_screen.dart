import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';

import '../../providers/language_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/delivery_tracking_provider.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() =>
      _OrderTrackingScreenState();
}

class _OrderTrackingScreenState
    extends State<OrderTrackingScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<DeliveryTrackingProvider>()
          .startTracking();
    });
  }

  @override
  Widget build(BuildContext context) {
    final order =
    context.watch<OrderProvider>();

    final tracking =
    context.watch<DeliveryTrackingProvider>();

    final isArabic =
        context.watch<LanguageProvider>().isArabic;

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding:
          const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 10),

              Container(
                height: 260,
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(30),
                ),
                clipBehavior: Clip.antiAlias,

                child: FlutterMap(
                  options: MapOptions(
                    initialCenter:
                    tracking.driverLocation,
                    initialZoom: 15,
                  ),

                  children: [

                    TileLayer(
                      urlTemplate:
                      'https://a.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png',
                      userAgentPackageName:
                      'com.example.table_go',
                    ),

                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points:
                          tracking.routePoints,
                          color:
                          AppColors.primary,
                          strokeWidth: 5,
                        ),
                      ],
                    ),

                    MarkerLayer(
                      markers: [

                        Marker(
                          point: tracking
                              .restaurantLocation,
                          width: 60,
                          height: 60,

                          child: const Icon(
                            Icons.restaurant,
                            color: Colors.red,
                            size: 34,
                          ),
                        ),

                        Marker(
                          point: tracking
                              .customerLocation,
                          width: 60,
                          height: 60,

                          child: const Icon(
                            Icons.home_rounded,
                            color: Colors.green,
                            size: 34,
                          ),
                        ),

                        Marker(
                          point:
                          tracking.driverLocation,
                          width: 70,
                          height: 70,

                          child: Container(
                            decoration: BoxDecoration(
                              gradient:
                              AppColors.gradient,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors
                                      .primary
                                      .withOpacity(0.35),
                                  blurRadius: 18,
                                ),
                              ],
                            ),

                            child: const Icon(
                              Icons
                                  .delivery_dining_rounded,
                              color: Colors.white,
                              size: 34,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [

                  Expanded(
                    child: _InfoCard(
                      title: isArabic
                          ? 'المسافة'
                          : 'Distance',

                      value:
                      '${tracking.remainingDistanceKm.toStringAsFixed(1)} km',
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: _InfoCard(
                      title: isArabic
                          ? 'الوقت المتوقع'
                          : 'ETA',

                      value:
                      '${tracking.etaMinutes} min',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Text(
                isArabic
                    ? 'تتبع الطلب'
                    : 'Track Your Order',

                style: const TextStyle(
                  fontSize: 28,
                  fontWeight:
                  FontWeight.w900,
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                tracking.arrived
                    ? isArabic
                    ? 'وصل مندوب التوصيل.'
                    : 'Delivery driver has arrived.'
                    : isArabic
                    ? 'مندوب التوصيل في الطريق إليك.'
                    : 'Delivery driver is on the way.',

                textAlign: TextAlign.center,

                style: const TextStyle(
                  color: AppColors.muted,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 22),

              Expanded(
                child:
                ListView.separated(
                  itemCount:
                  order.steps.length,

                  separatorBuilder:
                      (_, __) =>
                  const SizedBox(
                    height: 14,
                  ),

                  itemBuilder:
                      (context, index) {

                    final isActive =
                        index <=
                            order.currentStep;

                    final isCurrent =
                        index ==
                            order.currentStep;

                    return AnimatedContainer(
                      duration:
                      const Duration(
                        milliseconds: 300,
                      ),

                      padding:
                      const EdgeInsets
                          .all(16),

                      decoration:
                      BoxDecoration(
                        color:
                        AppColors.white,

                        borderRadius:
                        BorderRadius
                            .circular(
                          24,
                        ),

                        border:
                        Border.all(
                          color: isActive
                              ? AppColors
                              .primary
                              .withOpacity(
                              0.45)
                              : AppColors
                              .border,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color:
                            isCurrent
                                ? AppColors
                                .primary
                                .withOpacity(
                                0.14)
                                : Colors
                                .black
                                .withOpacity(
                                0.04),

                            blurRadius:
                            18,

                            offset:
                            const Offset(
                              0,
                              8,
                            ),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [

                          Container(
                            height: 52,
                            width: 52,

                            decoration:
                            BoxDecoration(
                              gradient:
                              isActive
                                  ? AppColors
                                  .gradient
                                  : null,

                              color:
                              isActive
                                  ? null
                                  : AppColors
                                  .background,

                              borderRadius:
                              BorderRadius
                                  .circular(
                                18,
                              ),
                            ),

                            child: Icon(
                              _iconForStep(
                                  index),

                              color:
                              isActive
                                  ? Colors
                                  .white
                                  : AppColors
                                  .muted,
                            ),
                          ),

                          const SizedBox(
                              width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                              children: [

                                Text(
                                  _titleForStep(
                                    index,
                                    isArabic,
                                  ),

                                  style:
                                  TextStyle(
                                    fontWeight:
                                    FontWeight
                                        .w900,

                                    color: isActive
                                        ? AppColors
                                        .text
                                        : AppColors
                                        .muted,
                                  ),
                                ),

                                const SizedBox(
                                    height: 4),

                                Text(
                                  _subtitleForStep(
                                    index,
                                    isArabic,
                                  ),

                                  style:
                                  const TextStyle(
                                    color:
                                    AppColors
                                        .muted,
                                    fontSize:
                                    13,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Icon(
                            isActive
                                ? Icons
                                .check_circle_rounded
                                : Icons
                                .radio_button_unchecked_rounded,

                            color: isActive
                                ? AppColors
                                .success
                                : AppColors
                                .muted,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              ElevatedButton(
                onPressed: () {

                  Navigator
                      .pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.main,
                        (route) => false,
                  );
                },

                child: Text(
                  isArabic
                      ? 'العودة للرئيسية'
                      : 'Back to Home',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconForStep(int index) {

    switch (index) {

      case 0:
        return Icons.check_circle_rounded;

      case 1:
        return Icons
            .restaurant_menu_rounded;

      case 2:
        return Icons
            .delivery_dining_rounded;

      case 3:
        return Icons.home_rounded;

      default:
        return Icons
            .radio_button_checked;
    }
  }

  String _titleForStep(
      int index,
      bool isArabic,
      ) {

    if (isArabic) {

      switch (index) {

        case 0:
          return 'تم استلام الطلب';

        case 1:
          return 'جاري التحضير';

        case 2:
          return 'الطلب بالطريق';

        case 3:
          return 'تم التسليم';

        default:
          return '';
      }
    }

    switch (index) {

      case 0:
        return 'Order Received';

      case 1:
        return 'Preparing Food';

      case 2:
        return 'On The Way';

      case 3:
        return 'Delivered';

      default:
        return '';
    }
  }

  String _subtitleForStep(
      int index,
      bool isArabic,
      ) {

    if (isArabic) {

      switch (index) {

        case 0:
          return 'تم استلام طلبك بنجاح';

        case 1:
          return 'المطعم يقوم بتحضير الطعام';

        case 2:
          return 'مندوب التوصيل في الطريق';

        case 3:
          return 'نتمنى لك وجبة شهية';

        default:
          return '';
      }
    }

    switch (index) {

      case 0:
        return 'Your order has been received';

      case 1:
        return 'Restaurant is preparing your food';

      case 2:
        return 'Delivery driver is on the way';

      case 3:
        return 'Enjoy your meal';

      default:
        return '';
    }
  }
}

class _InfoCard extends StatelessWidget {

  final String title;
  final String value;

  const _InfoCard({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.white,

        borderRadius:
        BorderRadius.circular(24),

        border:
        Border.all(
          color: AppColors.border,
        ),
      ),

      child: Column(
        children: [

          Text(
            title,

            style: const TextStyle(
              color: AppColors.muted,
              fontWeight:
              FontWeight.w700,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            value,

            style: const TextStyle(
              color: AppColors.text,
              fontWeight:
              FontWeight.w900,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}