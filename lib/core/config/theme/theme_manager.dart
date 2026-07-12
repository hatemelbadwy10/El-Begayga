import 'package:flutter/material.dart';

class ThemeManager {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
      appBarTheme: const AppBarTheme(surfaceTintColor: Colors.transparent),
      useMaterial3: true,
    );
  }

  static ThemeData get darkTheme {
    const background = Color(0xFF080B10);
    const surface = Color(0xFF111827);
    const surfaceVariant = Color(0xFF1F2937);
    const accent = Color(0xFFF97316);

    return ThemeData(
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: accent,
        onPrimary: Color(0xFF111827),
        secondary: Color(0xFF38BDF8),
        onSecondary: Color(0xFF07111D),
        error: Color(0xFFEF4444),
        onError: Colors.white,
        surface: surface,
        onSurface: Color(0xFFF9FAFB),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: background,
        foregroundColor: Color(0xFFF9FAFB),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: surface,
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
          foregroundColor: const Color(0xFFF9FAFB),
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: surfaceVariant),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: accent, width: 1.4),
        ),
      ),
      useMaterial3: true,
    );
  }
}
