import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../providers/delivery_language_provider.dart';
import '../../providers/order_provider.dart';

import 'widgets/delivery_current_card.dart';
import 'widgets/delivery_empty_box.dart';
import 'widgets/delivery_filter_tabs.dart';
import 'widgets/delivery_header.dart';
import 'widgets/delivery_order_card.dart';
import 'widgets/delivery_section_title.dart';
import 'widgets/delivery_small_stat_card.dart';
import 'widgets/delivery_summary_card.dart';

class DeliveryDashboardScreen extends StatefulWidget {
  const DeliveryDashboardScreen({super.key});

  @override
  State<DeliveryDashboardScreen> createState() =>
      _DeliveryDashboardScreenState();
}

class _DeliveryDashboardScreenState
    extends State<DeliveryDashboardScreen> {
  bool isOnline = true;
  String selectedFilter = 'Available';

  final Map<String, String>
  dynamicOrderStatuses = {};

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<OrderProvider>()
          .removeExpiredOrders();
    });
  }

  void logout() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
          (route) => false,
    );
  }

  String nextStatus(String status) {
    if (status == 'Available') {
      return 'Accepted';
    }

    if (status == 'Accepted') {
      return 'Picked Up';
    }

    if (status == 'Picked Up') {
      return 'Out for Delivery';
    }

    if (status == 'Out for Delivery') {
      return 'Delivered';
    }

    return 'Delivered';
  }

  void updateStatus(
      Map<String, dynamic> order,
      ) {
    final id = order['id'] as String;

    final status =
    order['status'] as String;

    final newStatus =
    nextStatus(status);

    if (newStatus == 'Delivered') {
      context
          .read<OrderProvider>()
          .markAsCompleted(
        order['realId'] as String,
      );

      setState(() {
        dynamicOrderStatuses
            .remove(id);

        selectedFilter =
        'Completed';
      });

      return;
    }

    setState(() {
      dynamicOrderStatuses[id] =
          newStatus;

      selectedFilter = 'Active';
    });
  }

  String buttonText(
      String status,
      bool isArabic,
      ) {
    if (isArabic) {
      switch (status) {
        case 'Available':
          return 'قبول الطلب';

        case 'Accepted':
          return 'تم الاستلام';

        case 'Picked Up':
          return 'بدء التوصيل';

        case 'Out for Delivery':
          return 'تم التسليم';

        default:
          return 'مكتمل';
      }
    }

    switch (status) {
      case 'Available':
        return 'Accept Order';

      case 'Accepted':
        return 'Mark as Picked Up';

      case 'Picked Up':
        return 'Start Delivery';

      case 'Out for Delivery':
        return 'Mark as Delivered';

      default:
        return 'Completed';
    }
  }

  IconData statusIcon(String status) {
    switch (status) {
      case 'Available':
        return Icons.assignment_outlined;

      case 'Accepted':
        return Icons
            .check_circle_outline_rounded;

      case 'Picked Up':
        return Icons
            .shopping_bag_outlined;

      case 'Out for Delivery':
        return Icons
            .delivery_dining_rounded;

      default:
        return Icons.done_all_rounded;
    }
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Available':
        return AppColors.primary;

      case 'Accepted':
        return AppColors.warning;

      case 'Picked Up':
        return Colors.blue;

      case 'Out for Delivery':
        return AppColors.success;

      default:
        return AppColors.muted;
    }
  }

  List<Map<String, dynamic>>
  buildOrders(
      OrderProvider provider,
      bool isArabic,
      ) {
    return provider.orders
        .map((order) {
      final displayId =
          '#TG-${order.id.substring(order.id.length - 4)}';

      final isCompleted =
          order.status == 'completed';

      return {
        'id': displayId,

        'realId': order.id,

        'customer': order.isTableOrder
            ? isArabic
            ? 'عميل الطاولة'
            : 'Table Customer'
            : isArabic
            ? 'عميل التوصيل'
            : 'Delivery Customer',

        'phone': '+970599000000',

        'restaurant':
        order.isTableOrder
            ? isArabic
            ? 'طلب طاولة'
            : 'Table Order'
            : isArabic
            ? 'طلب توصيل'
            : 'Delivery Order',

        'pickup': isArabic
            ? 'استلام من المطعم'
            : 'Restaurant Pickup',

        'dropoff':
        order.isTableOrder
            ? isArabic
            ? 'طاولة ${order.tableNumber}'
            : 'Table ${order.tableNumber}'
            : order.address ??
            (isArabic
                ? 'عنوان التوصيل'
                : 'Delivery Address'),

        'total': order.total,

        'status': isCompleted
            ? 'Delivered'
            : dynamicOrderStatuses[
        displayId] ??
            'Available',

        'isCompleted': isCompleted,
      };
    }).toList();
  }

  List<Map<String, dynamic>>
  filteredOrders(
      List<Map<String, dynamic>>
      orders,
      ) {
    return orders.where((order) {
      final status =
      order['status'];

      if (selectedFilter ==
          'Available') {
        return status ==
            'Available';
      }

      if (selectedFilter ==
          'Active') {
        return status !=
            'Available' &&
            status !=
                'Delivered';
      }

      if (selectedFilter ==
          'Completed') {
        return status ==
            'Delivered';
      }

      return false;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider =
    context.watch<OrderProvider>();

    final isArabic = context
        .watch<
        DeliveryLanguageProvider>()
        .isArabic;

    final orders = buildOrders(
      orderProvider,
      isArabic,
    );

    final availableCount =
        orders.where((order) {
          return order['status'] ==
              'Available';
        }).length;

    final activeOrders =
    orders.where((order) {
      return order['status'] !=
          'Available' &&
          order['status'] !=
              'Delivered';
    });

    final activeCount =
        activeOrders.length;

    final completedCount =
        orders.where((order) {
          return order['status'] ==
              'Delivered';
        }).length;

    final earnings = orders
        .where((order) =>
    order['status'] ==
        'Delivered')
        .fold<double>(
      0,
          (sum, order) =>
      sum +
          ((order['total']
          as double) *
              0.1),
    );

    final currentOrder =
    activeOrders.isNotEmpty
        ? activeOrders.first
        : null;

    final shownOrders =
    filteredOrders(orders);

    return Scaffold(
      backgroundColor:
      AppColors.background,
      body: SafeArea(
        child: ListView(
          padding:
          const EdgeInsets.fromLTRB(
            20,
            18,
            20,
            28,
          ),
          children: [
            DeliveryHeader(
              isOnline: isOnline,
              onChanged: (value) {
                setState(() {
                  isOnline = value;
                });
              },
              onLogout: logout,
            ),

            const SizedBox(
                height: 22),

            Align(
              alignment:
              Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  context
                      .read<
                      DeliveryLanguageProvider>()
                      .toggleLanguage();
                },
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration:
                  BoxDecoration(
                    color:
                    AppColors.white,
                    borderRadius:
                    BorderRadius
                        .circular(
                      18,
                    ),
                    border: Border.all(
                      color: AppColors
                          .border,
                    ),
                  ),
                  child: Text(
                    isArabic
                        ? 'English'
                        : 'العربية',
                    style:
                    const TextStyle(
                      color:
                      AppColors.text,
                      fontWeight:
                      FontWeight
                          .w900,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(
                height: 18),

            Row(
              children: [
                Expanded(
                  child:
                  DeliverySummaryCard(
                    title: isArabic
                        ? 'نشط'
                        : 'Active',
                    value:
                    activeCount
                        .toString(),
                    icon: Icons
                        .delivery_dining_rounded,
                  ),
                ),

                const SizedBox(
                    width: 14),

                Expanded(
                  child:
                  DeliverySummaryCard(
                    title: isArabic
                        ? 'مكتمل'
                        : 'Completed',
                    value:
                    completedCount
                        .toString(),
                    icon: Icons
                        .done_all_rounded,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child:
                  DeliverySmallStatCard(
                    title: isArabic
                        ? 'متاح'
                        : 'Available',
                    value:
                    availableCount
                        .toString(),
                    icon: Icons
                        .assignment_outlined,
                  ),
                ),

                const SizedBox(
                    width: 14),

                Expanded(
                  child:
                  DeliverySmallStatCard(
                    title: isArabic
                        ? 'الأرباح'
                        : 'Earnings',
                    value:
                    '\$${earnings.toStringAsFixed(2)}',
                    icon: Icons
                        .wallet_rounded,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 26),

            if (currentOrder !=
                null) ...[
              DeliverySectionTitle(
                title: isArabic
                    ? 'التوصيل الحالي'
                    : 'Current Delivery',
              ),

              const SizedBox(
                  height: 14),

              DeliveryCurrentCard(
                order: currentOrder,
                statusColor:
                statusColor(
                  currentOrder[
                  'status'],
                ),
                statusIcon:
                statusIcon(
                  currentOrder[
                  'status'],
                ),
              ),

              const SizedBox(
                  height: 26),
            ],

            DeliverySectionTitle(
              title: isArabic
                  ? 'الطلبات'
                  : 'Orders',
            ),

            const SizedBox(height: 14),

            DeliveryFilterTabs(
              selected:
              selectedFilter,
              onSelected: (value) {
                setState(() {
                  selectedFilter =
                      value;
                });
              },
            ),

            const SizedBox(height: 18),

            if (!isOnline &&
                selectedFilter ==
                    'Available')
              DeliveryEmptyBox(
                text: isArabic
                    ? 'أنت غير متصل حالياً.'
                    : 'You are offline. Turn online to receive orders.',
              )
            else if (shownOrders
                .isEmpty)
              DeliveryEmptyBox(
                text: isArabic
                    ? 'لا يوجد طلبات حالياً'
                    : 'No $selectedFilter orders right now',
              )
            else
              ...shownOrders
                  .map((order) {
                return DeliveryOrderCard(
                  order: order,
                  statusColor:
                  statusColor(
                    order['status'],
                  ),
                  statusIcon:
                  statusIcon(
                    order['status'],
                  ),
                  buttonText:
                  buttonText(
                    order['status'],
                    isArabic,
                  ),
                  onPressed:
                  order['status'] ==
                      'Delivered' ||
                      !isOnline
                      ? null
                      : () =>
                      updateStatus(
                        order,
                      ),
                );
              }),
          ],
        ),
      ),
    );
  }
}