import 'package:flutter/material.dart';
import 'color_palette.dart';

/// مجلد: core/theme
/// يحتوي على إعدادات التصميم الخاص بالتطبيق (الثيمات والألوان).
/// 
/// ملف: app_theme.dart
/// يحدد الثيمات الخاصة بالتطبيق (مثل الثيم الفاتح والداكن) وتنسيقات النصوص والـ AppBar وغيرها.
class AppTheme {
  // ----------------- الوضع النهاري (Light Theme) -----------------
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: ColorPalette.primaryColor,
      scaffoldBackgroundColor: ColorPalette.backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: ColorPalette.primaryColor,
        secondary: ColorPalette.secondaryColor,
        surface: ColorPalette.surfaceLight,
        error: ColorPalette.errorColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ColorPalette.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorPalette.primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          elevation: 2,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: ColorPalette.textPrimaryLight, fontWeight: FontWeight.bold, fontSize: 32),
        titleLarge: TextStyle(color: ColorPalette.textPrimaryLight, fontWeight: FontWeight.w600, fontSize: 20),
        bodyLarge: TextStyle(color: ColorPalette.textPrimaryLight, fontSize: 16),
        bodyMedium: TextStyle(color: ColorPalette.textSecondaryLight, fontSize: 14),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ColorPalette.surfaceLight,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: ColorPalette.textSecondaryLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: ColorPalette.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: ColorPalette.errorColor),
        ),
      ),
    );
  }

  // ----------------- الوضع الليلي (Dark Theme) -----------------
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: ColorPalette.primaryColor,
      scaffoldBackgroundColor: ColorPalette.backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: ColorPalette.primaryColor,
        secondary: ColorPalette.secondaryColor,
        surface: ColorPalette.surfaceDark,
        error: ColorPalette.errorColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ColorPalette.surfaceDark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorPalette.primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          elevation: 2,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: ColorPalette.textPrimaryDark, fontWeight: FontWeight.bold, fontSize: 32),
        titleLarge: TextStyle(color: ColorPalette.textPrimaryDark, fontWeight: FontWeight.w600, fontSize: 20),
        bodyLarge: TextStyle(color: ColorPalette.textPrimaryDark, fontSize: 16),
        bodyMedium: TextStyle(color: ColorPalette.textSecondaryDark, fontSize: 14),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ColorPalette.surfaceDark,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: ColorPalette.textSecondaryDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: ColorPalette.surfaceDark), // يفضل لون أغمق قليلاً من السطح
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: ColorPalette.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: ColorPalette.errorColor),
        ),
      ),
    );
  }
}
