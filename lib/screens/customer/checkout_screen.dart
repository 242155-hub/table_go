import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/table_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final addressController = TextEditingController();

  bool isTableOrder = false;
  bool isLoadingLocation = false;

  @override
  void dispose() {
    addressController.dispose();
    super.dispose();
  }

  Future<void> getCurrentLocation(bool isArabic) async {
    setState(() {
      isLoadingLocation = true;
    });

    try {
      bool serviceEnabled =
      await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        setState(() {
          isLoadingLocation = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isArabic
                  ? 'الرجاء تشغيل خدمة الموقع'
                  : 'Please enable location service',
            ),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      LocationPermission permission =
      await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission =
        await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          isLoadingLocation = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isArabic
                  ? 'الرجاء السماح بالوصول للموقع'
                  : 'Please allow location permission',
            ),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final position =
      await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
        timeLimit: const Duration(seconds: 8),
      );

      addressController.text =
      '${position.latitude}, ${position.longitude}';

      setState(() {
        isLoadingLocation = false;
      });
    } catch (e) {
      addressController.text =
      '31.5326, 35.0998';

      setState(() {
        isLoadingLocation = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isArabic
                ? 'تم استخدام موقع تجريبي بسبب مشكلة في المحاكي'
                : 'Demo location used because emulator location failed',
          ),
        ),
      );
    }
  }

  void goToPayment({
    required CartProvider cartProvider,
    required TableProvider tableProvider,
    required double total,
    required bool isArabic,
  }) {
    if (!isTableOrder && addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isArabic
                ? 'الرجاء إدخال عنوان التوصيل'
                : 'Please enter delivery address',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.pushNamed(
      context,
      AppRoutes.payment,
      arguments: {
        'total': total,
        'items': List.from(cartProvider.items),
        'isTableOrder': isTableOrder,
        'tableNumber': isTableOrder ? tableProvider.tableNumber : null,
        'address': isTableOrder ? null : addressController.text.trim(),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final table = context.watch<TableProvider>();
    final isArabic = context.watch<LanguageProvider>().isArabic;

    final hasTable = table.tableNumber != null;

    if (hasTable && !isTableOrder) {
      isTableOrder = true;
    }

    final deliveryFee = isTableOrder ? 0.0 : 2.99;
    final total = cart.totalPrice + deliveryFee;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(isArabic ? 'الدفع' : 'Checkout'),
      ),
      body: cart.items.isEmpty
          ? Center(
        child: Text(
          isArabic ? 'السلة فارغة' : 'Your cart is empty',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.muted,
          ),
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isArabic ? 'نوع الطلب' : 'Order Type',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: _OrderTypeCard(
                    title: isArabic ? 'توصيل' : 'Delivery',
                    subtitle: isArabic
                        ? 'إرسال الطلب للعنوان'
                        : 'Send order to address',
                    icon: Icons.delivery_dining_rounded,
                    selected: !isTableOrder,
                    onTap: () {
                      setState(() {
                        isTableOrder = false;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _OrderTypeCard(
                    title: isArabic ? 'طاولة' : 'Table',
                    subtitle: hasTable
                        ? isArabic
                        ? 'طاولة ${table.tableNumber}'
                        : 'Table ${table.tableNumber}'
                        : isArabic
                        ? 'امسح QR أولاً'
                        : 'Scan QR first',
                    icon: Icons.table_bar_rounded,
                    selected: isTableOrder,
                    onTap: hasTable
                        ? () {
                      setState(() {
                        isTableOrder = true;
                      });
                    }
                        : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isArabic
                                ? 'الرجاء مسح QR للطاولة أولاً'
                                : 'Please scan table QR first',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            if (isTableOrder)
              _InfoBox(
                icon: Icons.qr_code_scanner_rounded,
                title: isArabic ? 'طلب طاولة' : 'Table Order',
                text: isArabic
                    ? 'أنت تطلب من الطاولة ${table.tableNumber}.'
                    : 'You are ordering from Table ${table.tableNumber}.',
              )
            else
              _DeliveryAddressBox(
                controller: addressController,
                isArabic: isArabic,
                isLoading: isLoadingLocation,
                onLocationPressed: () {
                  getCurrentLocation(isArabic);
                },
              ),

            const SizedBox(height: 24),

            Text(
              isArabic ? 'الطلبات' : 'Items',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 14),

            ...cart.items.map(
                  (item) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(
                        item.meal.image,
                        height: 58,
                        width: 58,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        item.meal.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    Text(
                      'x${item.quantity}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            _SummaryRow(
              title: isArabic ? 'المجموع الفرعي' : 'Subtotal',
              value: cart.totalPrice,
            ),

            const SizedBox(height: 10),

            _SummaryRow(
              title: isArabic ? 'رسوم التوصيل' : 'Delivery Fee',
              value: deliveryFee,
            ),

            const Divider(height: 30),

            _SummaryRow(
              title: isArabic ? 'الإجمالي' : 'Total',
              value: total,
              isTotal: true,
            ),
          ],
        ),
      ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              goToPayment(
                cartProvider: context.read<CartProvider>(),
                tableProvider: context.read<TableProvider>(),
                total: total,
                isArabic: isArabic,
              );
            },
            child: Text(
              isArabic ? 'المتابعة للدفع' : 'Continue to Payment',
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderTypeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _OrderTypeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: selected ? AppColors.gradient : null,
          color: selected ? null : AppColors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? Colors.transparent : AppColors.border,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected ? Colors.white : AppColors.primary,
              size: 32,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                color: selected ? Colors.white : AppColors.text,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: selected ? Colors.white70 : AppColors.muted,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeliveryAddressBox extends StatelessWidget {
  final TextEditingController controller;
  final bool isArabic;
  final bool isLoading;
  final VoidCallback onLocationPressed;

  const _DeliveryAddressBox({
    required this.controller,
    required this.isArabic,
    required this.isLoading,
    required this.onLocationPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          TextField(
            controller: controller,
            maxLines: 3,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: isArabic
                  ? 'أدخل عنوان التوصيل...'
                  : 'Enter delivery address...',
              prefixIcon: const Icon(Icons.location_on_outlined),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: isLoading ? null : onLocationPressed,
              icon: isLoading
                  ? const SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Icon(Icons.my_location_rounded),
              label: Text(
                isArabic ? 'استخدام الموقع الحالي' : 'Use Current Location',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _InfoBox({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: 30,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text,
                  style: const TextStyle(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String title;
  final double value;
  final bool isTotal;

  const _SummaryRow({
    required this.title,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: isTotal ? AppColors.text : AppColors.muted,
            fontSize: isTotal ? 18 : 15,
            fontWeight: isTotal ? FontWeight.w900 : FontWeight.w700,
          ),
        ),
        const Spacer(),
        Text(
          '\$${value.toStringAsFixed(2)}',
          style: TextStyle(
            color: isTotal ? AppColors.primary : AppColors.text,
            fontSize: isTotal ? 20 : 15,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}