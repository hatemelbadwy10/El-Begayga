import 'package:flutter/material.dart';

class AppPalette {
  static const background = Color(0xFF070604);
  static const surface = Color(0xFF15120D);
  static const surfaceAlt = Color(0xFF0E0C09);
  static const border = Color(0xFF3A2F1D);
  static const borderMuted = Color(0xFF2A2318);
  static const gold = Color(0xFFF5B942);
  static const goldDark = Color(0xFFD99A2B);
  static const text = Color(0xFFFFF7E6);
  static const textMuted = Color(0xFFB5A78E);
  static const textSoft = Color(0xFFE7D8B7);
  static const disabled = Color(0xFF8A7B62);
  static const success = Color(0xFF22C55E);
  static const error = Color(0xFFEF4444);
}

class ThemeManager {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppPalette.gold),
      appBarTheme: const AppBarTheme(surfaceTintColor: Colors.transparent),
      useMaterial3: true,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppPalette.background,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppPalette.gold,
        onPrimary: AppPalette.surface,
        secondary: AppPalette.goldDark,
        onSecondary: AppPalette.background,
        error: AppPalette.error,
        onError: Colors.white,
        surface: AppPalette.surface,
        onSurface: AppPalette.text,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: AppPalette.background,
        foregroundColor: AppPalette.text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: AppPalette.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppPalette.text,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: AppPalette.borderMuted),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.borderMuted,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppPalette.gold, width: 1.4),
        ),
      ),
      useMaterial3: true,
    );
  }
}
