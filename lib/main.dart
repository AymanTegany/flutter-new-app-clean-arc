import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/pages/home_page.dart';

import 'init_dependencies.dart';

/// نقطة البداية لتطبيق Flutter.
/// هذا الملف مسؤول عن تشغيل التطبيق (runApp) وتهيئة الإعدادات الأولية
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const ProErpApp());
}

class ProErpApp extends StatefulWidget {
  const ProErpApp({super.key});

  @override
  State<ProErpApp> createState() => _ProErpAppState();
}

class _ProErpAppState extends State<ProErpApp> {
  // حالة الثيم الحالي (افتراضياً نجعله يعتمد على النظام أو نحدده بنهاري)
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pro ERP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode, // تحديد الوضع
      home: Builder(
        builder: (context) {
          return HomePage(
            onThemeToggle: toggleTheme,
            isDarkMode: _themeMode == ThemeMode.dark,
          );
        }
      ),
    );
  }
}
