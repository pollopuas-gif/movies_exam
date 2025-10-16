import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF1DB954);
  static const background = Color(0xFF121212);
  static const textPrimary = Colors.white;
  static const textSecondary = Colors.grey;
}

class AppTextStyles {
  static const title = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const subtitle = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );
}
