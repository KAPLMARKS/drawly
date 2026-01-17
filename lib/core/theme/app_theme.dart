import 'package:flutter/material.dart';
import 'package:drawly/core/theme/app_colors.dart';
import 'package:drawly/core/theme/app_fonts.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryPurple,
      scaffoldBackgroundColor: AppColors.almostBlack,
      fontFamily: AppFonts.roboto,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryPurple,
        secondary: AppColors.secondaryPurple,
        surface: AppColors.almostBlack,
        error: AppColors.red,
        onPrimary: AppColors.white,
        onSecondary: AppColors.white,
        onSurface: AppColors.white,
        onError: AppColors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppFonts.appBarTitle,
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      textTheme: TextTheme(
        displayLarge: AppFonts.regular,
        displayMedium: AppFonts.regular.copyWith(fontSize: 18),
        displaySmall: AppFonts.regular.copyWith(fontSize: 16),
        headlineMedium: AppFonts.appBarTitle,
        titleLarge: AppFonts.appBarTitle,
        titleMedium: AppFonts.button,
        bodyLarge: AppFonts.input.copyWith(color: AppColors.white),
        bodyMedium: AppFonts.input,
        labelLarge: AppFonts.button,
        labelMedium: AppFonts.label,
        labelSmall: AppFonts.label.copyWith(fontSize: 10),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        border: UnderlineInputBorder(
          borderSide: const BorderSide(color: AppColors.grey, width: 0.5),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: const BorderSide(color: AppColors.grey, width: 0.5),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: const BorderSide(color: AppColors.primaryPurple, width: 1),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: const BorderSide(color: AppColors.red, width: 1),
        ),
        labelStyle: AppFonts.label,
        hintStyle: AppFonts.hint,
        errorStyle: AppFonts.label.copyWith(color: AppColors.red),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryPurple,
          foregroundColor: AppColors.white,
          textStyle: AppFonts.button,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryPurple,
          textStyle: AppFonts.button,
        ),
      ),
      iconTheme: const IconThemeData(
        color: AppColors.white,
        size: 24,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.darkGrey,
        thickness: 0.5,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryPurple,
      ),
    );
  }
}
