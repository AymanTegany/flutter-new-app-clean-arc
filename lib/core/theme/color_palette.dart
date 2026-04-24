import 'package:flutter/material.dart';

/// مجلد: core/theme
/// 
/// ملف: color_palette.dart
/// يحتوي على ثوابت الألوان المستخدمة في التطبيق لسهولة تغييرها وتوحيدها.
class ColorPalette {
  // الألوان الأساسية (Primary Colors) - لون أزرق نيلي احترافي
  static const Color primaryColor = Color(0xFF4F46E5); // Indigo 600
  static const Color primaryDark = Color(0xFF3730A3);  // Indigo 800
  static const Color primaryLight = Color(0xFF818CF8); // Indigo 400

  // الألوان الثانوية (Secondary/Accent Colors)
  static const Color secondaryColor = Color(0xFF10B981); // Emerald 500 (للنجاح والإجراءات الإيجابية)
  static const Color accentColor = Color(0xFFF59E0B);    // Amber 500 (للتنبيهات والإبراز)

  // ألوان الخلفية - الوضع النهاري (Light Mode)
  static const Color backgroundLight = Color(0xFFF9FAFB); // Gray 50
  static const Color surfaceLight = Colors.white;

  // ألوان الخلفية - الوضع الليلي (Dark Mode)
  static const Color backgroundDark = Color(0xFF111827); // Gray 900
  static const Color surfaceDark = Color(0xFF1F2937);    // Gray 800

  // ألوان النصوص (Text Colors)
  static const Color textPrimaryLight = Color(0xFF111827);   // أسود داكن
  static const Color textSecondaryLight = Color(0xFF6B7280); // رمادي فاتح
  
  static const Color textPrimaryDark = Color(0xFFF9FAFB);    // أبيض
  static const Color textSecondaryDark = Color(0xFF9CA3AF);  // رمادي داكن

  // ألوان الحالات (Status Colors)
  static const Color errorColor = Color(0xFFEF4444);   // أحمر (خطأ)
  static const Color successColor = Color(0xFF10B981); // أخضر (نجاح)
  static const Color warningColor = Color(0xFFF59E0B); // برتقالي (تحذير)
  static const Color infoColor = Color(0xFF3B82F6);    // أزرق فاتح (معلومات)
}
