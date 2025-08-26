import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/login/view/login_screen.dart';
import 'package:map_club_new/widgets/custom_function.dart';

import '../../../const/app_constant.dart';
import '../../../utiles/assets.dart';
import '../../../widgets/custom_dialogs.dart';

class ResetPasswordController extends GetxController {
  TextEditingController newPassController = TextEditingController();
  TextEditingController confPassController = TextEditingController();
  bool newVisibility = true;
  bool confVisibility = true;

  resetPassword(String token,BuildContext context) async {
    showLoader();
    final encryptedPassword = encryptAES(
      newPassController.text.trim(),
      AppConstant.secretKey,
    );
    final encryptedPasswordConf = encryptAES(
      confPassController.text.trim(),
      AppConstant.secretKey,
    );
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.resetPass,
      context: context,
      isLoader: true,
      showSuccess: true,
      successMessage: L10Helper.of(Get.context!).passwordResetSuccessfully,
      body: {
        "token": token,
        "password": encryptedPassword,
        "passwordVerify": encryptedPasswordConf,
      },
    );
    if (response != null) {
      if (response['success']) {
        customSuccessDialog(
          image: AppAssets.check,
          // paddingTop: 40,
          // paddingBottom: 15,
          title: L10Helper.of(Get.context!).passwordResetSuccessfully,
          subTitle: L10Helper.of(Get.context!)!.yourPasswordHasBeenChanged,
          isBtn: false,
        );
        Future.delayed(Duration(seconds: 2), () {
          Get.back();
          Get.back();
        });
        // Get.offAll(() => LoginScreen());
      } else if (response['error']['code'] == "PASSWORD_RESET_TOKEN_INVALID") {
        Get.back();
      }
    }
    print('response.............. $response');
  }
}
