import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Raw brand colors ──────────────────────────────────────────
  static const Color primaryColor = Color(0xFF6C2C39);
  static const Color primaryLight = Color(0xFF8E4A58);
  static const Color primaryDark = Color(0xFF4A1723);
  static const Color primaryContainer = Color(0xFFF3E5E8);
  static const Color onPrimaryContainer = Color(0xFF4A1723);
  static const Color secondaryColor = Color(0xFFA66A75);
  static const Color secondaryContainer = Color(0xFFEBD5DA);
  static const Color onSurface = Color(0xFF292326);
  static const Color onSurfaceVariant = Color(0xFF6B5A5F);
  static const Color error = Color(0xFFBA1A1A);
  static const Color screenBg = Color(0xFFF8F2F4);

  // ── Tinted neutrals ───────────────────────────────────────────
  static const Color outline = Color(0xFFD9C3C8);
  static const Color outlineVariant = Color(0xFFEBDDE0);
  static const Color disabledBg = Color(0xFFE6DCDF);
  static const Color disabledFg = Color(0xFFA9999E);

  // ── Status colors ─────────────────────────────────────────────
  static const Color success = Color(0xFF2E7D5B);
  static const Color warning = Color(0xFFC77D1A);
  static const Color info = Color(0xFF4A6FA5);

  // ── Button colors ─────────────────────────────────────────────
  // Primary (filled / elevated)
  static const Color buttonPrimaryBg = primaryColor;
  static const Color buttonPrimaryFg = Colors.white;
  static const Color buttonPrimaryPressed = primaryDark;
  static const Color buttonPrimaryHover = primaryLight;

  // Secondary (soft filled)
  static const Color buttonSecondaryBg = primaryContainer;
  static const Color buttonSecondaryFg = primaryColor;
  static const Color buttonSecondaryPressed = secondaryContainer;

  // Outlined
  static const Color buttonOutlineBorder = primaryColor;
  static const Color buttonOutlineFg = primaryColor;
  static const Color buttonOutlinePressed = primaryContainer;

  // Text button
  static const Color buttonTextFg = primaryColor;
  static const Color buttonTextPressed = primaryContainer;

  // Destructive (delete, cancel, etc.)
  static const Color buttonDangerBg = error;
  static const Color buttonDangerFg = Colors.white;

  // Disabled (all button types)
  static const Color buttonDisabledBg = disabledBg;
  static const Color buttonDisabledFg = disabledFg;

  // Floating action button
  static const Color fabBg = primaryColor;
  static const Color fabFg = Colors.white;

  static const ColorScheme appColorScheme = ColorScheme.light(
    primary: primaryColor,
    onPrimary: Colors.white,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondaryColor,
    onSecondary: Colors.white,
    secondaryContainer: secondaryContainer,
    onSecondaryContainer: onPrimaryContainer,
    surface: Colors.white,
    onSurface: onSurface,
    onSurfaceVariant: onSurfaceVariant,
    outline: outline,
    outlineVariant: outlineVariant,
    error: error,
    onError: Colors.white,
  );

  // ── Gradients ─────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryColor, primaryLight],
  );

  static const LinearGradient softGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryContainer, screenBg],
  );
}
