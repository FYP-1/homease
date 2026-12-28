import 'package:flutter/material.dart';

class HomeaseColors {
  static const primary = Color(0xFF0F6B5F);
  static const primarySoft = Color(0xFFE7F3F0);
  static const primaryText = Color(0xFF0B4F47);
  static const accent = Color(0xFFD97941);
  static const background = Color(0xFFF6F8F7);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFF0F4F2);
  static const ink = Color(0xFF172521);
  static const muted = Color(0xFF52625E);
  static const border = Color(0xFFD7E0DD);
  static const inputBorder = Color(0xFF768A84);
  static const error = Color(0xFFB42318);
}

ThemeData buildHomeaseTheme() {
  final base = ThemeData(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: HomeaseColors.background,
    colorScheme: ColorScheme.fromSeed(seedColor: HomeaseColors.primary, primary: HomeaseColors.primary, surface: HomeaseColors.surface, error: HomeaseColors.error),
    textTheme: base.textTheme.apply(bodyColor: HomeaseColors.ink, displayColor: HomeaseColors.ink),
    appBarTheme: const AppBarTheme(backgroundColor: HomeaseColors.background, foregroundColor: HomeaseColors.ink, elevation: 0, centerTitle: false, titleTextStyle: TextStyle(color: HomeaseColors.ink, fontSize: 20, fontWeight: FontWeight.w700)),
    cardTheme: CardThemeData(color: HomeaseColors.surface, elevation: 0, margin: EdgeInsets.zero, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: HomeaseColors.border))),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(backgroundColor: HomeaseColors.primary, foregroundColor: Colors.white, minimumSize: const Size(48, 48), padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(foregroundColor: HomeaseColors.primaryText, minimumSize: const Size(48, 48), side: const BorderSide(color: HomeaseColors.inputBorder), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
    inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: HomeaseColors.inputBorder)), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: HomeaseColors.inputBorder)), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: HomeaseColors.primary, width: 2))),
    navigationBarTheme: const NavigationBarThemeData(backgroundColor: Colors.white, indicatorColor: HomeaseColors.primarySoft),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating, backgroundColor: Color(0xFF24332F)),
  );
}
