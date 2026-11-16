import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Typography system using Cairo with Arabic-first (RTL) & LTR support.
abstract final class AppTextStyles {
  static const List<String> fontFallbacks = ['Almarai', 'Cairo', 'sans-serif'];

  static TextStyle _base({
    required double fontSize,
    required FontWeight fontWeight,
    Color? color,
    double? height,
  }) {
    return GoogleFonts.cairo(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    ).copyWith(fontFamilyFallback: fontFallbacks);
  }

  static TextStyle get displayLarge =>
      _base(fontSize: 28.sp, fontWeight: FontWeight.w700, height: 1.25);

  static TextStyle get headlineLarge =>
      _base(fontSize: 24.sp, fontWeight: FontWeight.w700, height: 1.3);

  static TextStyle get headlineMedium =>
      _base(fontSize: 20.sp, fontWeight: FontWeight.w700, height: 1.3);

  static TextStyle get headlineSmall =>
      _base(fontSize: 18.sp, fontWeight: FontWeight.w700, height: 1.3);

  static TextStyle get titleLarge =>
      _base(fontSize: 18.sp, fontWeight: FontWeight.w700, height: 1.35);

  static TextStyle get titleMedium =>
      _base(fontSize: 16.sp, fontWeight: FontWeight.w600, height: 1.4);

  static TextStyle get bodyLarge =>
      _base(fontSize: 15.sp, fontWeight: FontWeight.w500, height: 1.5);

  static TextStyle get bodyMedium =>
      _base(fontSize: 14.sp, fontWeight: FontWeight.w400, height: 1.5);

  static TextStyle get bodySmall =>
      _base(fontSize: 12.sp, fontWeight: FontWeight.w400, height: 1.4);

  static TextStyle get labelLarge =>
      _base(fontSize: 15.sp, fontWeight: FontWeight.w700, height: 1.2);

  static TextStyle get labelMedium =>
      _base(fontSize: 13.sp, fontWeight: FontWeight.w600, height: 1.2);

  static TextStyle get labelSmall =>
      _base(fontSize: 11.sp, fontWeight: FontWeight.w600, height: 1.2);

  /// Builds a complete Material 3 [TextTheme] scaled cleanly for Light or Dark mode.
  static TextTheme buildTextTheme({required bool isDark}) {
    final primaryColor =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return TextTheme(
      displayLarge: displayLarge.copyWith(color: primaryColor),
      headlineLarge: headlineLarge.copyWith(color: primaryColor),
      headlineMedium: headlineMedium.copyWith(color: primaryColor),
      titleLarge: titleLarge.copyWith(color: primaryColor),
      titleMedium: titleMedium.copyWith(color: primaryColor),
      bodyLarge: bodyLarge.copyWith(color: primaryColor),
      bodyMedium: bodyMedium.copyWith(color: secondaryColor),
      bodySmall: bodySmall.copyWith(color: secondaryColor),
      labelLarge: labelLarge.copyWith(color: primaryColor),
      labelSmall: labelSmall.copyWith(color: secondaryColor),
    );
  }
}

