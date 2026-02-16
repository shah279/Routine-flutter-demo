import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Centralized text styles used across the app.
///
/// Keeping typography in one place ensures consistent sizing, weights,
/// and colors while maintaining the calm "Warm Paper" aesthetic.
class AppTextStyles {
  /// Main screen title (e.g., app title, task title).
  static const TextStyle title = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.2,
    color: AppColors.primaryText,
  );

  /// Regular body text (e.g., micro-step descriptions).
  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.primaryText,
  );

  /// Secondary text (e.g., step count, subtle labels).
  static const TextStyle secondary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
    color: AppColors.secondaryText,
  );

  /// Button text style for primary actions.
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
    color: Colors.white,
  );

  /// Small caption text (e.g., subtle helper or progress labels).
  static const TextStyle caption = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
  );
}
