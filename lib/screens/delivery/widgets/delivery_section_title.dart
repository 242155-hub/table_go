import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';

class DeliverySectionTitle extends StatelessWidget {
  final String title;

  const DeliverySectionTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w900,
        color: AppColors.text,
      ),
    );
  }
}