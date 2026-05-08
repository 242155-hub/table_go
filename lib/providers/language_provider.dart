import 'package:flutter/material.dart';

class LanguageProvider with ChangeNotifier {
  bool isArabic = false;

  Locale get locale => isArabic ? const Locale('ar') : const Locale('en');

  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;

  void toggleLanguage() {
    isArabic = !isArabic;
    notifyListeners();
  }
}