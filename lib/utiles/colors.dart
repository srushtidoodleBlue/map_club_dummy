import 'package:flutter/material.dart';

class AppColors {
  static final AppColors _instance = AppColors._internal();

  factory AppColors() {
    return _instance;
  }

  AppColors._internal();

  static const Color themeColor = Color(0xFFC02033);
  static const Color transparentColor = Colors.transparent;
  static const Color whiteColor = Colors.white;
  static const Color blueColor = Color(0xFF010150);
  static const Color blackColor = Colors.black;
  static const Color borderColor = Color(0xFF888888);
  static const Color selectedBgColor = Color(0xFFF9F9F9);
  static const Color lightGrey = Color(0xFFF1F1F1);
  static const Color errorColor = Color(0xFFEF262C);
  static const Color textColor = Color(0xFF666666);
  static const Color otpBoxBg = Color(0xFFD9D9D9);
  static const Color lightGreen = Color(0xFFE5FFE9);
  static const Color green = Color(0xFF00950F);
  static const Color overLayColor = Color(0xFF4D4D4D);
  static const Color lightRedColor = Color(0xFFFFE2E5);
  static const Color lightBorderColorColor = Color(0xFFE0E0E0);
  static const Color ratingColor = Color(0xFFFACC15);
  static const Color lightBgColor = Color(0xFFFCF9F9);
  static const Color notificationGreenColor = Color(0xFF30C606);
  static  Color shadowColor = Color(0xFFDDDBDB).withOpacity(0.35);
  static const Color hintColor = Color(0xFF9A9A9A);
  static const Color lightBlack = Color(0xFF4F4747);
  static const Color lightRRedColor2 = Color(0xFFDF8F99);
  static const Color unselectedColor = Color(0xFFAFAFAF);
  static const Color subTitleColor = Color(0xFF4B4B4B);
  static const Color plpBg = Color(0xFFF7F7F7);
  static const Color dividerColor = Color(0xFFD1D5DB);
  static const Color overLineColor = Color(0xFF8B8989);
  static const Color otpFillColor = Color(0xFFF3F3F4);
  static const Color darkTextColor = Color(0xFF333333);
}
