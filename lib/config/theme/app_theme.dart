import 'package:clean_post_app/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final appTheme = ThemeData(
    primaryColor: const Color.fromARGB(255, 231, 86, 96),
    scaffoldBackgroundColor: AppColors.background,
    brightness: Brightness.light,
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: AppColors.background,
      contentTextStyle: TextStyle(color: Colors.white)
    ),
  );
}