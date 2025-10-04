import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: const Color(0xFF006A6A),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF006A6A),
        secondary: Color(0xFF4A6572),
        surface: Color(0xFFFFFFFF),
        error: Color(0xFFB00020),
      ),
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      fontFamily: 'Inter',
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF4C9E9E),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF4C9E9E),
        secondary: Color(0xFF81C784),
        surface: Color(0xFF121212),
        error: Color(0xFFCF6679),
      ),
      scaffoldBackgroundColor: const Color(0xFF121212),
      fontFamily: 'Inter',
    );
  }
}
