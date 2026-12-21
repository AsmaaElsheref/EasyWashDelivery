import 'package:flutter/material.dart';

// الألوان الرئيسية
const Color primaryColor = Color(0xFF0274C6);
const Color secondaryColor = Color(0xFF55D0DF);
const Color lightBackgroundColor = Color(0xFFF8F9FA);
const Color darkBackgroundColor = Color(0xFF121212);
const Color lightTextColor = Color(0xFF333333);
const Color darkTextColor = Color(0xFFFFFFFF);
const Color lightGrey = Color(0xFFE9ECEF);
const Color darkGrey = Color(0xFF2D2D2D);

// تصميم التطبيق مع وضع مظلم
ThemeData getLightTheme() {
  final baseTheme = ThemeData.light();

  return baseTheme.copyWith(
    primaryColor: primaryColor,
    colorScheme: baseTheme.colorScheme.copyWith(
      primary: primaryColor,
      secondary: secondaryColor,
      background: lightBackgroundColor,
    ),
    dialogTheme: DialogThemeData(backgroundColor: Colors.white),
    scaffoldBackgroundColor: lightBackgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: primaryColor,
      elevation: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        fontFamily: 'Tajawal',
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: lightTextColor,
        fontFamily: 'Tajawal',
      ),
      displayMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: lightTextColor,
        fontFamily: 'Tajawal',
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: lightTextColor,
        fontFamily: 'Tajawal',
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Color(0xFF666666),
        fontFamily: 'Tajawal',
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: const TextStyle(
        fontFamily: 'Tajawal',
      ),
      hintStyle: const TextStyle(
        fontFamily: 'Tajawal',
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: 'Tajawal',
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: primaryColor,
      unselectedItemColor: Colors.grey,
    ),
    dividerColor: lightGrey,
    //fontFamily: 'Tajawal',
  );
}

ThemeData getDarkTheme() {
  final baseTheme = ThemeData.dark();

  return baseTheme.copyWith(
    primaryColor: primaryColor,
    colorScheme: baseTheme.colorScheme.copyWith(
      primary: primaryColor,
      secondary: secondaryColor,
      background: darkBackgroundColor,
    ),
    scaffoldBackgroundColor: darkBackgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: darkGrey,
      elevation: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        fontFamily: 'Tajawal',
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: darkTextColor,
        fontFamily: 'Tajawal',
      ),
      displayMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: darkTextColor,
        fontFamily: 'Tajawal',
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: darkTextColor,
        fontFamily: 'Tajawal',
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Color(0xFFAAAAAA),
        fontFamily: 'Tajawal',
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkGrey,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: const TextStyle(
        color: Colors.white70,
        fontFamily: 'Tajawal',
      ),
      hintStyle: const TextStyle(
        color: Colors.white54,
        fontFamily: 'Tajawal',
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: 'Tajawal',
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: darkGrey,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: darkGrey,
      selectedItemColor: primaryColor,
      unselectedItemColor: Colors.grey,
    ),
    dividerColor: Colors.grey[800],
    dialogTheme: DialogThemeData(
      backgroundColor: darkGrey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    //fontFamily: 'Tajawal',
  );
}