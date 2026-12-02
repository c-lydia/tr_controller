import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const background = Color(0xFF161D25);
  static const surface = Color(0xFF111820);
  static const cyan = Color(0xFF39D0C2);
  static const text = Color(0xFFE1E7EE);
  static const muted = Color(0xFF98A5B3);
  static const border = Color(0xFF2C3743);
  static const selected = Color(0x2639D0C2);
}

class AppTheme {
  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.cyan,
      onPrimary: AppColors.background,
      secondary: AppColors.cyan,
      onSecondary: AppColors.background,
      surfaceTint: Colors.transparent,
      surface: AppColors.surface,
      onSurface: AppColors.text,
      onSurfaceVariant: AppColors.muted,
      outline: AppColors.border,
    ),
    hoverColor: AppColors.selected,
    focusColor: AppColors.selected,
    highlightColor: AppColors.selected,
    splashColor: AppColors.selected,
    textTheme: const TextTheme(
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
        color: AppColors.text,
      ),
    ),
  );
}
