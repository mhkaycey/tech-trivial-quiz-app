import 'package:flutter/material.dart';
import 'package:stage1task/styles/colors.dart';

class AppTheme {
  static ThemeData lightTheme() {
    final base = ThemeData.light();
    return base.copyWith(
      primaryColor: AppColors.yellow500,
      scaffoldBackgroundColor: AppColors.white,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.yellow500,
        secondary: AppColors.yellow300,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.yellow500,
        foregroundColor: AppColors.white,
        elevation: 3,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.yellow500,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          elevation: 4,
        ),
      ),
      textTheme: base.textTheme.copyWith(
        titleLarge: base.textTheme.titleLarge?.copyWith(
          color: AppColors.gray800,
        ),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(
          color: AppColors.gray800,
        ),
      ),
    );
  }
}
