import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/app_colors.dart';
import '../../../providers/delivery_language_provider.dart';
import '../delivery_map_screen.dart';
import 'delivery_info_row.dart';

class DeliveryOrderCard extends StatelessWidget {
  final Map<String, dynamic> order;
  final Color statusColor;
  final IconData statusIcon;
  final String buttonText;
  final VoidCallback? onPressed;

  const DeliveryOrderCard({
    super.key,
    required this.order,
    required this.statusColor,
    required this.statusIcon,
    required this.buttonText,
    required this.onPressed,
  });

  Future<void> makePhoneCall(String phone) async {
    final Uri uri = Uri.parse('tel:$phone');

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isArabic =
        context.watch<DeliveryLanguageProvider>().isArabic;

    final status = order['status'] ?? '';

    final total = order['total'] is double
        ? order['total']
        : double.tryParse(
      order['total'].toString(),
    ) ??
        0.0;

    final isDelivered = status == 'Delivered';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 54,
                width: 54,
                decoration: BoxDecoration(
                  gradient:
                  isDelivered ? null : AppColors.gradient,
                  color: isDelivered
                      ? AppColors.background
                      : null,
                  borderRadius:
                  BorderRadius.circular(18),
                ),
                child: Icon(
                  statusIcon,
                  color: isDelivered
                      ? AppColors.muted
                      : Colors.white,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      order['id'] ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 17,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      order['restaurant'] ?? '',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color:
                  statusColor.withOpacity(0.12),
                  borderRadius:
                  BorderRadius.circular(18),
                ),
                child: Text(
                  _translateStatus(
                    status,
                    isArabic,
                  ),
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          DeliveryInfoRow(
            icon:
            Icons.person_outline_rounded,
            title:
            isArabic ? 'العميل' : 'Customer',
            value: order['customer'] ?? '',
          ),

          const SizedBox(height: 10),

          DeliveryInfoRow(
            icon: Icons.phone_outlined,
            title:
            isArabic ? 'الهاتف' : 'Phone',
            value: order['phone'] ?? '',
          ),

          const SizedBox(height: 10),

          DeliveryInfoRow(
            icon:
            Icons.storefront_outlined,
            title:
            isArabic ? 'الاستلام' : 'Pickup',
            value: order['pickup'] ?? '',
          ),

          const SizedBox(height: 10),

          DeliveryInfoRow(
            icon:
            Icons.location_on_outlined,
            title:
            isArabic ? 'التوصيل' : 'Dropoff',
            value: order['dropoff'] ?? '',
          ),

          const SizedBox(height: 10),

          DeliveryInfoRow(
            icon:
            Icons.payments_outlined,
            title:
            isArabic ? 'المجموع' : 'Total',
            value:
            '\$${total.toStringAsFixed(2)}',
          ),

          const SizedBox(height: 16),

          ClipRRect(
            borderRadius:
            BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: isDelivered ? 1 : 0.6,
              minHeight: 6,
              backgroundColor:
              AppColors.border,
              valueColor:
              AlwaysStoppedAnimation<Color>(
                statusColor,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final phone =
                        order['phone'] ??
                            '+970599000000';

                    await makePhoneCall(phone);
                  },
                  icon: const Icon(
                    Icons.call_outlined,
                  ),
                  label: Text(
                    isArabic
                        ? 'اتصال'
                        : 'Call',
                  ),
                  style:
                  OutlinedButton.styleFrom(
                    foregroundColor:
                    AppColors.primary,
                    side: const BorderSide(
                      color: AppColors.primary,
                    ),
                    minimumSize:
                    const Size(0, 48),
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DeliveryFakeMapScreen(
                              pickup:
                              order['pickup'] ??
                                  '',
                              dropoff:
                              order['dropoff'] ??
                                  '',
                            ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.map_outlined,
                  ),
                  label: Text(
                    isArabic
                        ? 'الخريطة'
                        : 'Map',
                  ),
                  style:
                  OutlinedButton.styleFrom(
                    foregroundColor:
                    AppColors.primary,
                    side: const BorderSide(
                      color: AppColors.primary,
                    ),
                    minimumSize:
                    const Size(0, 48),
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed:
              isDelivered ? null : onPressed,
              child: Text(buttonText),
            ),
          ),
        ],
      ),
    );
  }

  String _translateStatus(
      String status,
      bool isArabic,
      ) {
    if (!isArabic) return status;

    switch (status) {
      case 'Available':
        return 'متاح';

      case 'Accepted':
        return 'تم القبول';

      case 'Picked Up':
        return 'تم الاستلام';

      case 'Out for Delivery':
        return 'بالطريق';

      case 'Delivered':
        return 'تم التسليم';

      default:
        return status;
    }
  }
}