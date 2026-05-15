import 'package:flutter/material.dart';

class RipleyColors {
  // Colores institucionales Banco Ripley
  static const Color purple = Color(0xFF6A1B9A);      // Morado principal
  static const Color purpleLight = Color(0xFF9C27B0); // Morado claro
  static const Color purpleDark = Color(0xFF4A148C);  // Morado oscuro
  static const Color black = Color(0xFF1A1A1A);
  static const Color gold = Color(0xFFFFC107);
  static const Color white = Color(0xFFFFFFFF);
  static const Color grayLight = Color(0xFFF5F5F5);
  static const Color gray = Color(0xFF9E9E9E);
  static const Color grayDark = Color(0xFF424242);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE30613);
}

class RipleyTheme {
  static ThemeData lightTheme() {
    return ThemeData(
      primaryColor: RipleyColors.purple,
      scaffoldBackgroundColor: RipleyColors.grayLight,
      
      colorScheme: const ColorScheme.light(
        primary: RipleyColors.purple,
        secondary: RipleyColors.purpleLight,
        tertiary: RipleyColors.gold,
        error: RipleyColors.error,
        surface: RipleyColors.white,
      ),
      
      appBarTheme: const AppBarTheme(
        backgroundColor: RipleyColors.white,
        foregroundColor: RipleyColors.black,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: RipleyColors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: RipleyColors.purple,
          foregroundColor: RipleyColors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: RipleyColors.white,
      ),
    );
  }
}