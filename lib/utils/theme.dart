import 'package:flutter/material.dart';
import 'constants.dart';

ThemeData createAppTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.trustBlue,
      brightness: Brightness.light,
      primary: AppColors.trustBlue,
      error: AppColors.alertRed,
      surface: AppColors.medicalWhite,
    ),
    scaffoldBackgroundColor: AppColors.medicalWhite,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.trustBlue,
      foregroundColor: AppColors.medicalWhite,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: AppSizes.button,
        fontWeight: FontWeight.bold,
        color: AppColors.medicalWhite,
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: AppSizes.h1,
        fontWeight: FontWeight.bold,
        color: AppColors.textBlack,
      ),
      displayMedium: TextStyle(
        fontSize: AppSizes.h2,
        fontWeight: FontWeight.bold,
        color: AppColors.textBlack,
      ),
      bodyLarge: TextStyle(
        fontSize: AppSizes.body,
        fontWeight: FontWeight.normal,
        color: AppColors.textBlack,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.softText,
      ),
      labelLarge: TextStyle(
        fontSize: AppSizes.button,
        fontWeight: FontWeight.bold,
        color: AppColors.medicalWhite,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.trustBlue,
        foregroundColor: AppColors.medicalWhite,
        minimumSize: const Size(double.infinity, AppSizes.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        ),
        textStyle: const TextStyle(
          fontSize: AppSizes.button,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.calmGrey,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.alertRed,
      foregroundColor: AppColors.medicalWhite,
    ),
  );
}

class SituationTheme {
  final Color primaryColor;
  final Color backgroundColor;
  final Color onPrimaryColor;

  SituationTheme({
    required this.primaryColor,
    this.backgroundColor = AppColors.medicalWhite,
    this.onPrimaryColor = AppColors.medicalWhite,
  });

  factory SituationTheme.fromColor(Color color) {
    return SituationTheme(primaryColor: color);
  }

  Color get lightBackground => primaryColor.withOpacity(0.1);
  Color get checkBackground => primaryColor.withOpacity(0.08);
}
