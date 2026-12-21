// lib/core/themes/app_themes.dart
import 'package:flutter/material.dart';

class AppThemes {
  // الألوان الأساسية الجديدة بناءً على اللوجو
  static final Color primaryBlue = Color(0xFF0274C6);  // الأزرق الرئيسي
  static final Color accentTeal = Color(0xFF55D0DF);   // الفيروزي/التركواز
  static final Color pureWhite = Color(0xFFFFFFFF);    // الأبيض النقي

  // تدرج الألوان الرئيسي (الأزرق)
  static final MaterialColor primarySwatch = MaterialColor(0xFF0274C6, {
    50: Color(0xFFE6F2FD),
    100: Color(0xFFC0E0FA),
    200: Color(0xFF96CCF7),
    300: Color(0xFF6CB8F4),
    400: Color(0xFF4DA8F1),
    500: Color(0xFF2E98EE),  // لون أساسي قريب من #0274C6
    600: Color(0xFF2990EC),
    700: Color(0xFF2385E9),
    800: Color(0xFF1D7BE7),
    900: Color(0xFF126AE2),
  });

  // تدرج الأزرق الداكن (للأزرق الأساسي #0274C6)
  static final MaterialColor blueSwatch = MaterialColor(0xFF0274C6, {
    50: Color(0xFFE5F3FE),
    100: Color(0xFFBFE1FC),
    200: Color(0xFF94CEFA),
    300: Color(0xFF69BAF8),
    400: Color(0xFF48ABF6),
    500: Color(0xFF0274C6),  // اللون الأساسي المطلوب
    600: Color(0xFF026CB9),
    700: Color(0xFF0161AD),
    800: Color(0xFF0157A0),
    900: Color(0xFF01448B),
  });

  // تدرج الفيروزي (#55D0DF)
  static final MaterialColor tealSwatch = MaterialColor(0xFF55D0DF, {
    50: Color(0xFFEAF9FC),
    100: Color(0xFFCAF0F7),
    200: Color(0xFFA7E7F2),
    300: Color(0xFF84DDED),
    400: Color(0xFF69D5E9),
    500: Color(0xFF4FCEE5),  // لون أساسي قريب من #55D0DF
    600: Color(0xFF48C9E2),
    700: Color(0xFF3FC2DE),
    800: Color(0xFF36BCDA),
    900: Color(0xFF26B0D3),
  });

  static final Color lightBackground = Color(0xFFF8F9FA);
  static final Color darkBackground = Color(0xFF121826);
  static final Color darkSurface = Color(0xFF1E293B);

  static ThemeData lightTheme = ThemeData(
    primaryColor: primaryBlue,
    primarySwatch: blueSwatch,  // استخدام التدرج الأزرق
    colorScheme: ColorScheme.light(
      primary: primaryBlue,      // الأزرق الرئيسي
      secondary: accentTeal,     // الفيروزي كـ secondary
      surface: pureWhite,        // الخلفيات
      background: lightBackground,
    ),
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightBackground,
    appBarTheme: AppBarTheme(
      color: pureWhite,
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFF1E293B)),
      titleTextStyle: TextStyle(
        color: Color(0xFF1E293B),
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Tajawal',
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: pureWhite,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey[50],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primaryBlue, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      labelStyle: TextStyle(color: Colors.grey[700]),
      hintStyle: TextStyle(color: Colors.grey[500]),
    ),
    buttonTheme: ButtonThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: pureWhite, backgroundColor: primaryBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: primaryBlue),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryBlue,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: accentTeal.withOpacity(0.1),
      labelStyle: TextStyle(color: primaryBlue),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: primaryBlue,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryBlue,
      foregroundColor: pureWhite,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: Color(0xFF60A5FA), // أزرق أفتح للوضع المظلم
    primarySwatch: blueSwatch,
    colorScheme: ColorScheme.dark(
      primary: Color(0xFF60A5FA),      // أزرق أفتح
      secondary: Color(0xFF5EEAD4),    // فيروزي أفتح
      surface: darkSurface,
      background: darkBackground,
    ),
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBackground,
    cardColor: darkSurface,
    appBarTheme: AppBarTheme(
      color: darkSurface,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Tajawal',
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFF1E293B),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[700]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Color(0xFF60A5FA), width: 2),
      ),
      labelStyle: TextStyle(color: Colors.grey[400]),
      hintStyle: TextStyle(color: Colors.grey[500]),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white, backgroundColor: Color(0xFF1D4ED8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}