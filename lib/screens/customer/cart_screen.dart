import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final isArabic =
        context.watch<LanguageProvider>().isArabic;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          isArabic ? 'السلة' : 'My Cart',
        ),
      ),
      body: cart.items.isEmpty
          ? _EmptyCart(isArabic: isArabic)
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                20,
                12,
                20,
                20,
              ),
              itemCount: cart.items.length,
              separatorBuilder: (_, __) =>
              const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final item = cart.items[index];

                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius:
                    BorderRadius.circular(24),
                    border: Border.all(
                      color: AppColors.border,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withOpacity(0.04),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius:
                        BorderRadius.circular(
                          18,
                        ),
                        child: Image.network(
                          item.meal.image,
                          height: 84,
                          width: 84,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.meal.name,
                              style:
                              const TextStyle(
                                fontSize: 16,
                                fontWeight:
                                FontWeight.w900,
                                color:
                                AppColors.text,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '\$${item.meal.price.toStringAsFixed(2)}',
                              style:
                              const TextStyle(
                                color:
                                AppColors.primary,
                                fontWeight:
                                FontWeight.w900,
                              ),
                            ),
                            const SizedBox(
                                height: 10),
                            Row(
                              children: [
                                _QtyButton(
                                  icon:
                                  Icons.remove,
                                  onTap: () {
                                    cart.decrease(
                                      item.meal,
                                    );
                                  },
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets
                                      .symmetric(
                                    horizontal: 12,
                                  ),
                                  child: Text(
                                    item.quantity
                                        .toString(),
                                    style:
                                    const TextStyle(
                                      fontWeight:
                                      FontWeight
                                          .w900,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                _QtyButton(
                                  icon: Icons.add,
                                  onTap: () {
                                    cart.increase(
                                      item.meal,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          cart.removeFromCart(
                            item.meal,
                          );
                        },
                        icon: const Icon(
                          Icons
                              .delete_outline_rounded,
                          color:
                          AppColors.danger,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          _CartSummary(
            total: cart.totalPrice,
            isArabic: isArabic,
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 34,
        width: 34,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        child: Icon(
          icon,
          size: 18,
          color: AppColors.text,
        ),
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  final double total;
  final bool isArabic;

  const _CartSummary({
    required this.total,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    final deliveryFee = 2.99;
    final finalTotal = total + deliveryFee;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          _PriceRow(
            title:
            isArabic ? 'المجموع الفرعي' : 'Subtotal',
            value: total,
          ),
          const SizedBox(height: 10),
          _PriceRow(
            title:
            isArabic ? 'رسوم التوصيل' : 'Delivery Fee',
            value: deliveryFee,
          ),
          const Divider(height: 28),
          _PriceRow(
            title: isArabic ? 'الإجمالي' : 'Total',
            value: finalTotal,
            isTotal: true,
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.checkout,
                );
              },
              child: Text(
                isArabic
                    ? 'إكمال الطلب'
                    : 'Go to Checkout',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String title;
  final double value;
  final bool isTotal;

  const _PriceRow({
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
            color: isTotal
                ? AppColors.text
                : AppColors.muted,
            fontSize: isTotal ? 18 : 15,
            fontWeight: isTotal
                ? FontWeight.w900
                : FontWeight.w600,
          ),
        ),
        const Spacer(),
        Text(
          '\$${value.toStringAsFixed(2)}',
          style: TextStyle(
            color: isTotal
                ? AppColors.primary
                : AppColors.text,
            fontSize: isTotal ? 20 : 15,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class _EmptyCart extends StatelessWidget {
  final bool isArabic;

  const _EmptyCart({
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                gradient: AppColors.gradient,
                borderRadius:
                BorderRadius.circular(38),
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                color: Colors.white,
                size: 56,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              isArabic
                  ? 'السلة فارغة'
                  : 'Your cart is empty',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isArabic
                  ? 'أضف بعض الوجبات اللذيذة وستظهر هنا.'
                  : 'Add some delicious meals and they will appear here.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.muted,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}