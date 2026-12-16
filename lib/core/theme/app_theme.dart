import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppColors appColors;
  AppTheme(this.appColors);

  ThemeData get theme => ThemeData(
    scaffoldBackgroundColor: appColors.surface,

    appBarTheme: AppBarThemeData(
      centerTitle: false,
      backgroundColor: Colors.transparent,
      foregroundColor: appColors.primary,
    ),
    colorScheme: ColorScheme(
      brightness: appColors.brightness,
      primary: appColors.primary,
      onPrimary: appColors.onPrimary,
      secondary: appColors.secondary,
      onSecondary: appColors.onSecondary,
      error: appColors.error,
      onError: appColors.onError,
      surface: appColors.surface,
      onSurface: appColors.onSurface,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: appColors.primary,
        foregroundColor: appColors.onPrimary,
        textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.all(16),
        minimumSize: const Size(double.infinity, 56),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: appColors.inputs,
      prefixIconColor: appColors.secondary,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.stroke, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.stroke, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.primary, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.error, width: 1),
      ),
      hintStyle: TextStyle(color: appColors.secondary, fontSize: 16),
      suffixIconColor: appColors.disable,
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: appColors.surface,
        foregroundColor: appColors.primary,
        textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(width: 1, color: appColors.stroke),
        ),
        padding: const EdgeInsets.all(16),
        minimumSize: const Size(double.infinity, 56),
      ),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        color: appColors.secondary,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        fontSize: 22,
        color: appColors.secondary,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        fontSize: 20,
        color: appColors.secondary,
        fontWeight: FontWeight.bold,
      ),
      labelLarge: TextStyle(fontSize: 22, color: appColors.secondary),
      labelMedium: TextStyle(fontSize: 20, color: appColors.secondary),
      labelSmall: TextStyle(fontSize: 18, color: appColors.secondary),
      bodyLarge: TextStyle(fontSize: 16, color: appColors.secondary),
      bodyMedium: TextStyle(fontSize: 14, color: appColors.secondary),
      bodySmall: TextStyle(fontSize: 12, color: appColors.secondary),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: appColors.onPrimary,
      selectedItemColor: appColors.primary,
      unselectedItemColor: appColors.disable,
      type: .fixed,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: appColors.primary,
      foregroundColor: appColors.onPrimary,
      shape: CircleBorder(),
      elevation: 0,
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: appColors.primary,
      )
    )
  );
}
