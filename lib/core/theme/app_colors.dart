import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Raw brand colors (defined once)
  static const Color primaryColor = Color(0xFF6C2C39);
  static const Color primaryContainer = Color(0xFFF3E5E8);
  static const Color onPrimaryContainer = Color(0xFF4A1723);
  static const Color secondaryColor = Color(0xFFA66A75);
  static const Color onSurface = Color(0xFF292326);
  static const Color error = Color(0xFFBA1A1A);
  static const Color screenBg = Color(0xFFF8F2F4); // very light maroon tint

  static const ColorScheme appColorScheme = ColorScheme.light(
    primary: primaryColor,
    onPrimary: Colors.white,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondaryColor,
    onSecondary: Colors.white,
    surface: Colors.white,
    onSurface: onSurface,
    error: error,
    // screenBg : screenBg,
  );
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryColor, Color(0xFF8E4A58)],
  );
}
