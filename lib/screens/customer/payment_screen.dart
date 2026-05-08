import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../models/order_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/order_provider.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() =>
      _PaymentScreenState();
}

class _PaymentScreenState
    extends State<PaymentScreen> {
  String paymentMethod = 'Cash';
  bool isLoading = false;

  final TextEditingController cardController =
  TextEditingController();

  final TextEditingController expiryController =
  TextEditingController();

  final TextEditingController cvvController =
  TextEditingController();

  @override
  void dispose() {
    cardController.dispose();
    expiryController.dispose();
    cvvController.dispose();
    super.dispose();
  }

  bool validatePayment(bool isArabic) {
    if (paymentMethod == 'Online') {
      if (cardController.text.trim().isEmpty ||
          expiryController.text.trim().isEmpty ||
          cvvController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isArabic
                  ? 'الرجاء تعبئة بيانات البطاقة'
                  : 'Please fill all card details',
            ),
            backgroundColor: Colors.red,
          ),
        );
        return false;
      }

      if (cardController.text.trim().length < 12) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isArabic
                  ? 'الرجاء إدخال رقم بطاقة صحيح'
                  : 'Please enter a valid card number',
            ),
            backgroundColor: Colors.red,
          ),
        );
        return false;
      }

      if (cvvController.text.trim().length < 3) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isArabic
                  ? 'الرجاء إدخال CVV صحيح'
                  : 'Please enter a valid CVV',
            ),
            backgroundColor: Colors.red,
          ),
        );
        return false;
      }
    }

    return true;
  }

  Future<void> confirmOrder(
      Map<String, dynamic> args,
      bool isArabic,
      ) async {
    if (!validatePayment(isArabic)) return;

    setState(() => isLoading = true);

    await Future.delayed(
      const Duration(seconds: 1),
    );

    if (!mounted) return;

    final cartProvider =
    context.read<CartProvider>();

    final orderProvider =
    context.read<OrderProvider>();

    final notificationProvider =
    context.read<NotificationProvider>();

    final order = Order(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),
      items: List.from(args['items'] ?? []),
      total: args['total'] as double,
      isTableOrder:
      args['isTableOrder'] as bool,
      tableNumber:
      args['tableNumber'] as int?,
      address: args['address'] as String?,
    );

    orderProvider.addOrder(order);

    notificationProvider
        .addDeliveryNotification(
      title: isArabic
          ? 'طلب جديد'
          : 'New Order',
      body: order.isTableOrder
          ? isArabic
          ? 'طلب جديد من الطاولة ${order.tableNumber}'
          : 'New table order from Table ${order.tableNumber}'
          : isArabic
          ? 'طلب توصيل جديد إلى ${order.address}'
          : 'New delivery order to ${order.address}',
    );

    notificationProvider
        .addCustomerNotification(
      title: isArabic
          ? 'تم تأكيد الطلب'
          : 'Order Confirmed',
      body: isArabic
          ? 'تم إرسال طلبك بنجاح.'
          : 'Your order has been placed successfully.',
    );

    cartProvider.clear();

    setState(() => isLoading = false);

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.tracking,
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isArabic =
        context.watch<LanguageProvider>().isArabic;

    final args =
    ModalRoute.of(context)
        ?.settings
        .arguments
    as Map<String, dynamic>?;

    if (args == null) {
      return Scaffold(
        body: Center(
          child: Text(
            isArabic
                ? 'بيانات الدفع غير موجودة'
                : 'Payment data not found',
          ),
        ),
      );
    }

    final total = args['total'] as double;

    final items =
    List.from(args['items'] ?? []);

    final isTableOrder =
    args['isTableOrder'] as bool;

    final tableNumber =
    args['tableNumber'];

    final address = args['address'];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          isArabic ? 'الدفع' : 'Payment',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _TotalCard(
            total: total,
            isArabic: isArabic,
          ),

          const SizedBox(height: 18),

          _OrderInfoCard(
            isArabic: isArabic,
            isTableOrder: isTableOrder,
            tableNumber: tableNumber,
            address: address,
            itemsCount: items.length,
          ),

          const SizedBox(height: 24),

          Text(
            isArabic
                ? 'ملخص الطلب'
                : 'Order Summary',
            style: const TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.w900,
              fontSize: 20,
            ),
          ),

          const SizedBox(height: 14),

          ...items.map((item) {
            return Container(
              margin:
              const EdgeInsets.only(
                bottom: 12,
              ),
              padding:
              const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius:
                BorderRadius.circular(
                  20,
                ),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius:
                    BorderRadius.circular(
                      14,
                    ),
                    child: Image.network(
                      item.meal.image,
                      height: 52,
                      width: 52,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.meal.name,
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
                  Text(
                    'x${item.quantity}',
                    style:
                    const TextStyle(
                      color:
                      AppColors.muted,
                      fontWeight:
                      FontWeight
                          .w800,
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 12),

          Text(
            isArabic
                ? 'طريقة الدفع'
                : 'Payment Method',
            style: const TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.w900,
              fontSize: 20,
            ),
          ),

          const SizedBox(height: 14),

          _PaymentOption(
            title: isTableOrder
                ? isArabic
                ? 'الدفع عند الطاولة'
                : 'Cash at Table'
                : isArabic
                ? 'الدفع عند التوصيل'
                : 'Cash on Delivery',
            subtitle: isTableOrder
                ? isArabic
                ? 'ادفع مباشرة عند الطاولة'
                : 'Pay directly at the table'
                : isArabic
                ? 'ادفع عند وصول الطلب'
                : 'Pay when your order arrives',
            icon:
            Icons.payments_outlined,
            value: 'Cash',
            groupValue: paymentMethod,
            onChanged: (value) {
              setState(
                    () =>
                paymentMethod = value,
              );
            },
          ),

          const SizedBox(height: 14),

          _PaymentOption(
            title: isArabic
                ? 'الدفع الإلكتروني'
                : 'Electronic Payment',
            subtitle: isArabic
                ? 'الدفع باستخدام البطاقة'
                : 'Pay using card or wallet',
            icon:
            Icons.credit_card_rounded,
            value: 'Online',
            groupValue: paymentMethod,
            onChanged: (value) {
              setState(
                    () =>
                paymentMethod = value,
              );
            },
          ),

          if (paymentMethod == 'Online')
            ...[
              const SizedBox(height: 18),

              Container(
                padding:
                const EdgeInsets.all(
                  18,
                ),
                decoration:
                BoxDecoration(
                  color:
                  AppColors.white,
                  borderRadius:
                  BorderRadius
                      .circular(24),
                  border: Border.all(
                    color:
                    AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller:
                      cardController,
                      keyboardType:
                      TextInputType
                          .number,
                      decoration:
                      InputDecoration(
                        labelText: isArabic
                            ? 'رقم البطاقة'
                            : 'Card Number',
                        hintText:
                        '1234 5678 9012 3456',
                        prefixIcon:
                        const Icon(
                          Icons
                              .credit_card,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 14),

                    Row(
                      children: [
                        Expanded(
                          child:
                          TextField(
                            controller:
                            expiryController,
                            keyboardType:
                            TextInputType
                                .datetime,
                            decoration:
                            InputDecoration(
                              labelText: isArabic
                                  ? 'تاريخ الانتهاء'
                                  : 'Expiry',
                              hintText:
                              'MM/YY',
                              prefixIcon:
                              const Icon(
                                Icons
                                    .date_range,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                            width: 12),

                        Expanded(
                          child:
                          TextField(
                            controller:
                            cvvController,
                            keyboardType:
                            TextInputType
                                .number,
                            obscureText:
                            true,
                            decoration:
                            InputDecoration(
                              labelText:
                              'CVV',
                              hintText:
                              '123',
                              prefixIcon:
                              const Icon(
                                Icons
                                    .lock_outline,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],

          const SizedBox(height: 30),

          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () => confirmOrder(
                args,
                isArabic,
              ),
              child: isLoading
                  ? const SizedBox(
                height: 24,
                width: 24,
                child:
                CircularProgressIndicator(
                  color:
                  Colors.white,
                  strokeWidth:
                  2.5,
                ),
              )
                  : Text(
                isArabic
                    ? 'تأكيد الطلب'
                    : 'Confirm Order',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalCard extends StatelessWidget {
  final double total;
  final bool isArabic;

  const _TotalCard({
    required this.total,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: AppColors.gradient,
        borderRadius:
        BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            isArabic
                ? 'المبلغ الإجمالي'
                : 'Total Amount',
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${total.toStringAsFixed(2)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderInfoCard extends StatelessWidget {
  final bool isArabic;
  final bool isTableOrder;
  final dynamic tableNumber;
  final dynamic address;
  final int itemsCount;

  const _OrderInfoCard({
    required this.isArabic,
    required this.isTableOrder,
    required this.tableNumber,
    required this.address,
    required this.itemsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius:
        BorderRadius.circular(24),
        border:
        Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              gradient: AppColors.gradient,
              borderRadius:
              BorderRadius.circular(16),
            ),
            child: Icon(
              isTableOrder
                  ? Icons.table_bar_rounded
                  : Icons.location_on_outlined,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  isTableOrder
                      ? isArabic
                      ? 'طلب طاولة'
                      : 'Table Order'
                      : isArabic
                      ? 'طلب توصيل'
                      : 'Delivery Order',
                  style: const TextStyle(
                    color: AppColors.text,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isTableOrder
                      ? isArabic
                      ? 'طاولة $tableNumber • $itemsCount عناصر'
                      : 'Table $tableNumber • $itemsCount items'
                      : '$address • $itemsCount items',
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 13,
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

class _PaymentOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String value;
  final String groupValue;
  final ValueChanged<String> onChanged;

  const _PaymentOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final selected =
        value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration:
        const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius:
          BorderRadius.circular(24),
          border: Border.all(
            color: selected
                ? AppColors.primary
                : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                gradient: selected
                    ? AppColors.gradient
                    : null,
                color: selected
                    ? null
                    : AppColors.background,
                borderRadius:
                BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: selected
                    ? Colors.white
                    : AppColors.primary,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style:
                    const TextStyle(
                      fontWeight:
                      FontWeight.w900,
                      color:
                      AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style:
                    const TextStyle(
                      color:
                      AppColors.muted,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons
                  .radio_button_checked
                  : Icons
                  .radio_button_off,
              color: selected
                  ? AppColors.primary
                  : AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}