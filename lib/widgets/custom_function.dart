import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../presentation/filter_menu/view/filter_menu.dart';
import '../utiles/colors.dart';
import 'package:encrypt/encrypt.dart' as encrypt;




String encryptAES(String plainText, String base64Key) {
  final key = encrypt.Key.fromBase64(base64Key);
  final encrypter = encrypt.Encrypter(
    encrypt.AES(
      key,
      mode: encrypt.AESMode.ecb,
      padding: 'PKCS7',
    ),
  );

  final encrypted = encrypter.encrypt(plainText);
  return encrypted.base64;
}

Color hexToColor(String? hex) {
  if (hex == null || hex.isEmpty) {
    return Colors.transparent;
  }

  // Remove unwanted "Color" or extra text
  hex = hex.replaceAll("Color", "").trim();

  // Must start with #
  if (!hex.startsWith("#")) {
    return Colors.transparent; // or fallback
  }

  // Remove #
  hex = hex.substring(1);

  // Add opacity if only 6 chars
  if (hex.length == 6) {
    hex = "FF$hex";
  }

  try {
    return Color(int.parse(hex, radix: 16));
  } catch (e) {
    debugPrint("Invalid hex color: $hex");
    return Colors.transparent; // fallback color
  }
}
String capitalizeFirstLetter(String text) {
  if (text.isEmpty) return text;
  return text[0].toUpperCase() + text.substring(1).toLowerCase();
}

String capitalizeEachWord(String text) {
  if (text.isEmpty) return text;

  return text
      .split(RegExp(r'[\s_-]+')) // split by space, underscore, hyphen
      .map((word) {
    if (word.isEmpty) return "";
    return word[0].toUpperCase() + word.substring(1).toLowerCase();
  })
      .join(" "); // keep spaces
}


hideKeyboard(BuildContext context) {
  FocusScope.of(context).requestFocus(FocusNode());
}

void showLoader() {
  Get.closeAllSnackbars(); // Close all Snackbars first
  {
    Get.dialog(
      Dialog(
        backgroundColor: AppColors.transparentColor,
        elevation: 0,
        child: Container(
          height: 30,
          width: 30,
          color: Colors.transparent,
          child: Center(
            child: CircularProgressIndicator(color: AppColors.themeColor),
          ),
          // Center(
          //   child: Container(
          //     decoration: BoxDecoration(
          //       color: Colors.white70,
          //       borderRadius: BorderRadius.circular(10),
          //
          //     ),
          //     child: Lottie.asset(AppAssets.loader),
          //   ),
          // ),
        ),
      ),
      barrierDismissible: false, // Prevent dismissal on outside tap
      transitionCurve: Curves.easeInOut,
    );
  }
}

void hideLoader() {
  if (Get.isDialogOpen == true) {
    Get.until((route) => !Get.isDialogOpen!); // Ensure all dialogs are closed
  }
}
