import 'package:flutter/material.dart';
import 'colors.dart';

ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.secondary,
  primaryColor: AppColors.primary,
  fontFamily: 'Roboto',
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14),
    ),
  ),
);
