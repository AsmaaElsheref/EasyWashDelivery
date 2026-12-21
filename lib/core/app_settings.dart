import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('ar');

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isArabic => _locale.languageCode == 'ar';

  AppSettings() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    // تحميل وضع المظهر
    final isDark = prefs.getBool('is_dark_mode') ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    // تحميل اللغة
    final languageCode = prefs.getString('language') ?? 'ar';
    _locale = Locale(languageCode);

    notifyListeners();
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final newIsDark = !isDarkMode;

    _themeMode = newIsDark ? ThemeMode.dark : ThemeMode.light;
    await prefs.setBool('is_dark_mode', newIsDark);

    notifyListeners();
  }

  Future<void> setTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    await prefs.setBool('is_dark_mode', isDark);

    notifyListeners();
  }

  Future<void> changeLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();

    _locale = Locale(languageCode);
    await prefs.setString('language', languageCode);

    notifyListeners();
  }

  Future<void> toggleLanguage() async {
    final newLanguage = isArabic ? 'en' : 'ar';
    await changeLanguage(newLanguage);
  }
}