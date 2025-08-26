import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController{
  var selectedLocale = const Locale('en');

  void changeLocale(Locale locale) {
    selectedLocale = locale;
    Get.updateLocale(locale);
    update(['language']);
  }
}