// lib/core/localization/app_localizations.dart
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'Clean | Laundry Service',
      'home': 'Home',
      'categories': 'Categories',
      'featured_services': 'Featured Services',
      'nearby_services': 'Nearby Services',
      'view_all': 'View All',
      'search': 'Search for service...',
      'add_to_cart': 'Add to Cart',
      'cart': 'Cart',
      'checkout': 'Checkout',
      'track_order': 'Track Order',
      'profile': 'Profile',
      'settings': 'Settings',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'logout': 'Logout',
    },
    'ar': {
      'app_title': 'نظيف | خدمة الغسيل',
      'home': 'الرئيسية',
      'categories': 'التصنيفات',
      'featured_services': 'الخدمات المميزة',
      'nearby_services': 'خدمات قريبة منك',
      'view_all': 'عرض الكل',
      'search': 'ابحث عن خدمة...',
      'add_to_cart': 'أضف إلى السلة',
      'cart': 'سلة التسوق',
      'checkout': 'إتمام الطلب',
      'track_order': 'تتبع الطلب',
      'profile': 'حسابي',
      'settings': 'الإعدادات',
      'dark_mode': 'الوضع المظلم',
      'language': 'اللغة',
      'logout': 'تسجيل الخروج',
    },
  };

  String get appTitle => _localizedValues[locale.languageCode]!['app_title']!;
  String get home => _localizedValues[locale.languageCode]!['home']!;
  String get categories => _localizedValues[locale.languageCode]!['categories']!;
  String get featuredServices => _localizedValues[locale.languageCode]!['featured_services']!;
  String get nearbyServices => _localizedValues[locale.languageCode]!['nearby_services']!;
  String get viewAll => _localizedValues[locale.languageCode]!['view_all']!;
  String get search => _localizedValues[locale.languageCode]!['search']!;
  String get addToCart => _localizedValues[locale.languageCode]!['add_to_cart']!;
  String get cart => _localizedValues[locale.languageCode]!['cart']!;
  String get checkout => _localizedValues[locale.languageCode]!['checkout']!;
  String get trackOrder => _localizedValues[locale.languageCode]!['track_order']!;
  String get profile => _localizedValues[locale.languageCode]!['profile']!;
  String get settings => _localizedValues[locale.languageCode]!['settings']!;
  String get darkMode => _localizedValues[locale.languageCode]!['dark_mode']!;
  String get language => _localizedValues[locale.languageCode]!['language']!;
  String get logout => _localizedValues[locale.languageCode]!['logout']!;
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}