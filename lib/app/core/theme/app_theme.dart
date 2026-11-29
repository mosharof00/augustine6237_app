import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';

class AppTheme {
  AppTheme._();

  /// Dark-first Meggram theme (single source of readable light text).
  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColor.background,
      canvasColor: AppColor.background,
      cardColor: AppColor.surface,
      dividerColor: AppColor.borderSubtle,
      textTheme: _buildTextTheme(AppColor.textPrimary),
      primaryTextTheme: _buildTextTheme(AppColor.textPrimary),
      colorScheme: const ColorScheme.dark(
        primary: AppColor.brand,
        secondary: AppColor.brandAmber,
        error: AppColor.error,
        surface: AppColor.surface,
        onPrimary: AppColor.white,
        onSecondary: AppColor.background,
        onSurface: AppColor.textPrimary,
        onError: AppColor.white,
      ),
      appBarTheme: AppBarTheme(
        titleTextStyle: _font(18.sp, FontWeight.w600, AppColor.textPrimary),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColor.background,
        foregroundColor: AppColor.textPrimary,
        iconTheme: const IconThemeData(color: AppColor.textPrimary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColor.surfaceSubtle,
        hintStyle: _font(14.sp, FontWeight.w400, AppColor.textDim),
        labelStyle: _font(14.sp, FontWeight.w500, AppColor.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColor.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColor.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColor.brand, width: 1.2),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColor.surface,
        contentTextStyle: TextStyle(color: AppColor.textPrimary),
      ),
    );
  }

  /// Kept for callers that still reference light(); mirrors dark readability.
  static ThemeData light() => dark();

  static TextStyle _font(double size, FontWeight weight, Color color) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
  }

  static TextTheme _buildTextTheme(Color baseColor) {
    return TextTheme(
      displayLarge: _font(32.sp, FontWeight.w700, baseColor),
      displayMedium: _font(28.sp, FontWeight.w700, baseColor),
      headlineLarge: _font(24.sp, FontWeight.w600, baseColor),
      headlineMedium: _font(20.sp, FontWeight.w600, baseColor),
      titleLarge: _font(18.sp, FontWeight.w600, baseColor),
      titleMedium: _font(16.sp, FontWeight.w500, baseColor),
      titleSmall: _font(14.sp, FontWeight.w500, baseColor),
      bodyLarge: _font(16.sp, FontWeight.w400, baseColor),
      bodyMedium: _font(14.sp, FontWeight.w400, baseColor),
      bodySmall: _font(12.sp, FontWeight.w400, AppColor.textSecondary),
      labelLarge: _font(14.sp, FontWeight.w500, baseColor),
      labelSmall: _font(11.sp, FontWeight.w400, AppColor.textDim),
    );
  }
}
