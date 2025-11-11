import 'package:dreemz/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

ThemeData appTheme() {
  const letterSpacing = 0.0;
  return ThemeData.light().copyWith(
    primaryColor: AppColors.primaryColor,
    secondaryHeaderColor: AppColors.primaryColor,
    splashColor: Colors.white,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.scaffoldBackgroundColor,

      unselectedIconTheme: IconThemeData(color: Colors.grey),

      unselectedLabelStyle: TextStyle(color: Colors.black),

      unselectedItemColor: Colors.grey,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: AppColors.scaffoldBackgroundColor,
    ),
    colorScheme: ColorScheme.light(
      secondary: Colors.yellow.shade700,
      primary: AppColors.primaryColor,
      onPrimary: Colors.white
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.all(AppColors.primaryColor),
      ),
    ),
    cardTheme: const CardThemeData(color: Colors.white),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        fontSize: 13,

        fontWeight: FontWeight.w600,
      ),
      prefixIconColor: Colors.grey,
      suffixIconColor: Colors.grey,
    ),
    dividerTheme: DividerThemeData(

      thickness: .6,
    ),
    textTheme: TextTheme(
      bodyMedium: const TextStyle(
        fontSize: 15,
        color: Colors.black,
        fontWeight: FontWeight.w400,

        letterSpacing: letterSpacing,
      ),
      bodySmall: const TextStyle(
        fontSize: 11,
        color: Colors.grey,
        fontWeight: FontWeight.w400,

        letterSpacing: letterSpacing,
      ),
      labelLarge: const TextStyle(
        fontSize: 18,
        color: Colors.black,
        fontWeight: FontWeight.w500,

        letterSpacing: letterSpacing,
      ),
      labelMedium: const TextStyle(
        fontSize: 12,
        color: Colors.black,
        fontWeight: FontWeight.w500,

        letterSpacing: letterSpacing,
      ),
      labelSmall: const TextStyle(
        fontSize: 10,
        color: Colors.black,
        fontWeight: FontWeight.w500,

        letterSpacing: letterSpacing,
      ),
      bodyLarge: const TextStyle(
        fontSize: 22,
        color: Colors.black,
        fontWeight: FontWeight.w800,

        letterSpacing: letterSpacing,
      ),
      titleSmall: TextStyle(
        fontSize: 14,

        fontWeight: FontWeight.w400,

        letterSpacing: letterSpacing,
      ),
      titleLarge: const TextStyle(
        fontSize: 22,
        color: Colors.black,
        fontWeight: FontWeight.bold,

        letterSpacing: letterSpacing,
      ),
      titleMedium: const TextStyle(
        fontSize: 16,
        color: Colors.black,
        fontWeight: FontWeight.w600,

        letterSpacing: letterSpacing,
      ),
    ),
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    appBarTheme: const AppBarTheme(
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      backgroundColor: AppColors.scaffoldBackgroundColor,
      elevation: 0,
    ),
  );
}
