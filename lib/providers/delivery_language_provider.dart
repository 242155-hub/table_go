import 'package:flutter/material.dart';

class DeliveryLanguageProvider with ChangeNotifier {
  bool isArabic = false;

  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;

  void toggleLanguage() {
    isArabic = !isArabic;
    notifyListeners();
  }
}