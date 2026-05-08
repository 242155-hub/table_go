import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFFF6B00);
  static const primaryDark = Color(0xFFE85D04);
  static const secondary = Color(0xFF111827);
  static const background = Color(0xFFF7F7F8);
  static const card = Color(0xFFFFFFFF);
  static const text = Color(0xFF111827);
  static const muted = Color(0xFF6B7280);
  static const border = Color(0xFFE5E7EB);
  static const success = Color(0xFF22C55E);
  static const danger = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
  static const white = Colors.white;
  static const black = Color(0xFF0B0F19);

  static const gradient = LinearGradient(
    colors: [Color(0xFFFF7A18), Color(0xFFFF3D00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}