import 'package:flutter/material.dart';

class AppTheme {
  // Visionary App Color Palette
  static const Color primaryBlue = Color(0xFF1A3A6D);
  static const Color secondaryGreen = Color(0xFF6DDCCF);
  static const Color lightBlue = Color(0xFF3B82F6);
  static const Color softCoral = Color(0xFFFFA07A);
  static const Color lightGray = Color(0xFFF4F6F8);
  static const Color mediumGray = Color(0xFFA0AEC0);
  static const Color darkCharcoal = Color(0xFF2D3748);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        brightness: Brightness.light,
        primary: primaryBlue,
        secondary: secondaryGreen,
        surface: Colors.white,
        background: lightGray,
        error: softCoral,
      ),
      scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: darkCharcoal,
        elevation: 0,
        centerTitle: false,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightGray,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryBlue, width: 2),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: primaryBlue,
        unselectedItemColor: mediumGray,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        brightness: Brightness.dark,
        primary: secondaryGreen,
        secondary: primaryBlue,
        surface: const Color(0xFF1E293B),
        background: const Color(0xFF0F172A),
        error: softCoral,
      ),
      scaffoldBackgroundColor: const Color(0xFF0F172A),
    );
  }

  // Chat UI specific colors
  static const Color chatUserBubble = primaryBlue;
  static const Color chatAiBubble = Color(0xFFF1F5F9);
  static const Color chatSystemBubble = Color(0xFFFEF3C7);
  
  // Severity colors
  static const Color severityLow = Color(0xFF10B981);
  static const Color severityMedium = Color(0xFFF59E0B);
  static const Color severityHigh = Color(0xFFEF4444);
  static const Color severityEmergency = Color(0xFFDC2626);
}