import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// App-wide theme configuration.
///
/// Defines a calm, low-stimulation visual style using the app color tokens.
/// Uses Material 3 and applies consistent background and button styling.
class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.button,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
    ),
  );
}
