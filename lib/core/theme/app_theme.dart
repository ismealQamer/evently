import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppColors appColors;
  AppTheme(this.appColors);
  ThemeData get theme => ThemeData(
    colorScheme: ColorScheme(
      brightness: appColors.brightness,
      primary: appColors.maincolor,
      onPrimary: appColors.inputscolor,
      secondary: appColors.maintextcolor,
      onSecondary: appColors.inputscolor,
      error: appColors.errorcolor,
      onError: appColors.inputscolor,
      surface: appColors.backgroundcolor,
      onSurface: appColors.maincolor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: appColors.backgroundcolor,
      foregroundColor: appColors.maintextcolor,
      centerTitle: true,
      elevation: 0,
      shadowColor: Colors.transparent,
    ),
    scaffoldBackgroundColor: appColors.backgroundcolor,
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: appColors.inputscolor,
      contentPadding: EdgeInsets.all(16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      prefixIconColor: appColors.maintextcolor,
      suffixIconColor: appColors.maintextcolor,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 1, color: appColors.strokecolor),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 1, color: appColors.strokecolor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 1, color: appColors.strokecolor),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 1, color: appColors.errorcolor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 1, color: appColors.errorcolor),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: EdgeInsets.all(16),
        minimumSize: Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: TextStyle(fontSize: 16, fontWeight: .bold),
        foregroundColor: Colors.white,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.all(16),
        minimumSize: Size(double.infinity, 56),
        backgroundColor: appColors.maincolor.withAlpha(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: TextStyle(fontSize: 16, fontWeight: .bold),
        foregroundColor: appColors.maincolor,
      ),
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(color: appColors.maintextcolor),
      displayMedium: TextStyle(color: appColors.maintextcolor),
      displaySmall: TextStyle(color: appColors.maintextcolor),
      titleLarge: TextStyle(color: appColors.maintextcolor),
      titleMedium: TextStyle(color: appColors.maintextcolor),
      titleSmall: TextStyle(color: appColors.maintextcolor),
      bodyLarge: TextStyle(color: appColors.maintextcolor),
      bodyMedium: TextStyle(color: appColors.maintextcolor),
      bodySmall: TextStyle(color: appColors.maintextcolor),
      headlineLarge: TextStyle(color: appColors.maintextcolor),
      headlineMedium: TextStyle(color: appColors.maintextcolor),
      headlineSmall: TextStyle(color: appColors.maintextcolor),
      labelLarge: TextStyle(color: appColors.maintextcolor),
      labelMedium: TextStyle(color: appColors.maintextcolor),
      labelSmall: TextStyle(color: appColors.maintextcolor),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: appColors.maincolor,
      foregroundColor: Colors.white,
      shape: CircleBorder(),
    ),
  );
}
