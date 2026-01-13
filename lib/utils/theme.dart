import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants.dart';

ThemeData createAppTheme() {
  final baseTextTheme = GoogleFonts.interTextTheme();
  final displayTextTheme = GoogleFonts.outfitTextTheme();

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
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent, // Modern transparent app bar
      foregroundColor: AppColors.textBlack,
      elevation: 0,
      centerTitle: false, // Left align for more modern feel
      titleTextStyle: displayTextTheme.titleLarge?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.textBlack,
        letterSpacing: -0.5,
      ),
      iconTheme: const IconThemeData(color: AppColors.textBlack),
    ),
    textTheme: baseTextTheme.copyWith(
      displayLarge: displayTextTheme.displayLarge?.copyWith(
        fontSize: AppSizes.h1,
        fontWeight: FontWeight.w800,
        color: AppColors.textBlack,
        letterSpacing: -1.0,
        height: 1.1,
      ),
      displayMedium: displayTextTheme.displayMedium?.copyWith(
        fontSize: AppSizes.h2,
        fontWeight: FontWeight.w700,
        color: AppColors.textBlack,
        letterSpacing: -0.5,
        height: 1.2,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        fontSize: AppSizes.body,
        fontWeight: FontWeight.w400,
        color: AppColors.textBlack,
        height: 1.5,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.softText,
        height: 1.5,
      ),
      labelLarge: displayTextTheme.labelLarge?.copyWith(
        fontSize: AppSizes.button,
        fontWeight: FontWeight.w600,
        color: AppColors.medicalWhite,
        letterSpacing: 0.5,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.trustBlue,
        foregroundColor: AppColors.medicalWhite,
        elevation: 0,
        minimumSize: const Size(double.infinity, AppSizes.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // More rounded modern look
        ),
        textStyle: displayTextTheme.labelLarge?.copyWith(
          fontSize: AppSizes.button,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.calmGrey,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24), // Softer corners
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.alertRed,
      foregroundColor: AppColors.medicalWhite,
      elevation: 4,
      shape: CircleBorder(), // Classic circle or RRect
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

  Color get lightBackground => primaryColor.withValues(alpha: 0.1);
  Color get checkBackground => primaryColor.withValues(alpha: 0.08);
}
