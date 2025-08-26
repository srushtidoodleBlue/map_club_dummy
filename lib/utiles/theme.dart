import 'package:flutter/material.dart';

import 'colors.dart';

class AppTheme {
  static final AppTheme _instance = AppTheme._internal();

  factory AppTheme() {
    return _instance;
  }

  AppTheme._internal();

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBgColor,
    primaryColor: AppColors.themeColor,
    dialogTheme: const DialogThemeData(barrierColor: AppColors.overLayColor,backgroundColor: AppColors.whiteColor,),
    appBarTheme:  AppBarTheme(
      surfaceTintColor: AppColors.whiteColor,
      shadowColor: AppColors.shadowColor,
      elevation: 1,
      backgroundColor: AppColors.whiteColor,
      iconTheme: IconThemeData(color: AppColors.whiteColor),
      titleTextStyle: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.textColor),
      bodyLarge: TextStyle(color: AppColors.textColor),
      labelLarge: TextStyle(color: AppColors.blackColor),
      bodySmall: TextStyle(color: AppColors.borderColor,fontSize: 11),
    ),
    colorScheme: const ColorScheme.light(
      primary: AppColors.themeColor,
      secondary: AppColors.green,
      error: AppColors.errorColor,
      surface: AppColors.lightBgColor,
    ),
    inputDecorationTheme: InputDecorationTheme(
      // filled: true,
      // fillColor: AppColors.otpBoxBg,
      labelStyle: const TextStyle(color: AppColors.textColor),
      hintStyle: const TextStyle(color: AppColors.hintColor),
      // border: OutlineInputBorder(
      //   borderSide: const BorderSide(color: AppColors.borderColor),
      //   borderRadius: BorderRadius.circular(5),
      //
      // ),
      // enabledBorder:  OutlineInputBorder(
      //   borderSide: const BorderSide(color: AppColors.borderColor),
      //   borderRadius: BorderRadius.circular(5),
      //
      // ),
      // focusedBorder: OutlineInputBorder(
      //   borderSide: const BorderSide(color: AppColors.borderColor),
      //   borderRadius: BorderRadius.circular(5),
      // ),
      // errorBorder: OutlineInputBorder(
      //   borderSide: const BorderSide(color: AppColors.errorColor),
      //   borderRadius: BorderRadius.circular(5),
      //
      // ),
      // focusedErrorBorder: OutlineInputBorder(
      //   borderSide: const BorderSide(color: AppColors.errorColor),
      //   borderRadius: BorderRadius.circular(5),
      //
      // ),
      errorStyle: const TextStyle(
        color: AppColors.errorColor,
      ),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.blackColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.themeColor,
        foregroundColor: AppColors.whiteColor,
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  );
}
