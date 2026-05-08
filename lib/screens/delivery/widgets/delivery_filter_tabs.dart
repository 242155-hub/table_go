import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/app_colors.dart';
import '../../../providers/delivery_language_provider.dart';

class DeliveryFilterTabs extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const DeliveryFilterTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic =
        context.watch<DeliveryLanguageProvider>().isArabic;

    final filters = [
      'Available',
      'Active',
      'Completed',
    ];

    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) =>
        const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final filter = filters[index];

          final isSelected =
              selected == filter;

          return GestureDetector(
            onTap: () => onSelected(filter),
            child: AnimatedContainer(
              duration:
              const Duration(milliseconds: 250),
              padding:
              const EdgeInsets.symmetric(
                horizontal: 18,
              ),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? AppColors.gradient
                    : null,
                color: isSelected
                    ? null
                    : AppColors.white,
                borderRadius:
                BorderRadius.circular(18),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : AppColors.border,
                ),
              ),
              child: Center(
                child: Text(
                  _translateFilter(
                    filter,
                    isArabic,
                  ),
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : AppColors.text,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _translateFilter(
      String filter,
      bool isArabic,
      ) {
    if (!isArabic) return filter;

    switch (filter) {
      case 'Available':
        return 'متاح';

      case 'Active':
        return 'نشط';

      case 'Completed':
        return 'مكتمل';

      default:
        return filter;
    }
  }
}