import 'package:bookia/core/utils/text_styles.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

class AppThemes {
  static final ThemeData lightTheme = ThemeData(
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.darkGrayColor),
    ),
    scaffoldBackgroundColor: AppColors.backgroundColor,
    fontFamily: AppFonts.dmSerifDisplay,
    appBarTheme: const AppBarThemeData(
      surfaceTintColor: AppColors.backgroundColor,
      backgroundColor: AppColors.backgroundColor,
      elevation: 0.0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyles.textStyle15.copyWith(color: AppColors.grayColor),
      hintStyle: TextStyles.textStyle15.copyWith(color: AppColors.grayColor),
      filled: true,
      fillColor: AppColors.fillColor,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 1),
      ),
    ),
    textSelectionTheme: const TextSelectionThemeData(
      selectionHandleColor: AppColors.primaryColor,
    ),
  );
}
