import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_routes.dart';
import '../../../providers/delivery_language_provider.dart';
import '../../../providers/notification_provider.dart';

class DeliveryHeader extends StatelessWidget {
  final bool isOnline;
  final ValueChanged<bool> onChanged;
  final VoidCallback onLogout;

  const DeliveryHeader({
    super.key,
    required this.isOnline,
    required this.onChanged,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic =
        context.watch<DeliveryLanguageProvider>().isArabic;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppColors.gradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 62,
            width: 62,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.delivery_dining_rounded,
              color: Colors.white,
              size: 38,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic
                      ? 'الرئيسية'
                      : 'Delivery Home',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  isOnline
                      ? isArabic
                      ? 'أنت متصل وتستقبل الطلبات'
                      : 'You are online and receiving orders'
                      : isArabic
                      ? 'أنت غير متصل'
                      : 'You are offline',
                  style: const TextStyle(
                    color: Colors.white70,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.deliveryNotifications,
              );
            },
            child: Stack(
              children: [
                Container(
                  height: 46,
                  width: 46,
                  margin:
                  const EdgeInsets.only(
                    right: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white
                        .withOpacity(0.22),
                    borderRadius:
                    BorderRadius.circular(
                      14,
                    ),
                  ),
                  child: const Icon(
                    Icons
                        .notifications_none_rounded,
                    color: Colors.white,
                  ),
                ),

                Positioned(
                  right: 6,
                  top: 6,
                  child:
                  Consumer<NotificationProvider>(
                    builder:
                        (context, provider, _) {
                      final count = provider
                          .deliveryNotifications
                          .length;

                      if (count == 0) {
                        return const SizedBox();
                      }

                      return Container(
                        padding:
                        const EdgeInsets.all(
                          4,
                        ),
                        decoration:
                        const BoxDecoration(
                          color: Colors.red,
                          shape:
                          BoxShape.circle,
                        ),
                        constraints:
                        const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Center(
                          child: Text(
                            '$count',
                            style:
                            const TextStyle(
                              color:
                              Colors.white,
                              fontSize: 10,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: isOnline,
            activeColor: Colors.white,
            activeTrackColor:
            Colors.white.withOpacity(
              0.4,
            ),
            inactiveThumbColor:
            Colors.white,
            inactiveTrackColor:
            Colors.black26,
            onChanged: onChanged,
          ),

          IconButton(
            onPressed: onLogout,
            icon: const Icon(
              Icons.logout_rounded,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}