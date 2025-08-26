import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/view/my_ac_detail_screen.dart';
import 'package:map_club_new/presentation/change_email/model/account_details_request.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:map_club_new/widgets/show_toast.dart';

class ChangeEmailController extends GetxController {
  TextEditingController emailController = TextEditingController();

  updateEmail(
    BuildContext context,
    String email,
    String otp,
    String securityToken,
  ) async {
    showLoader();
    final AccountDetailsRequest request = AccountDetailsRequest(
      verificationCode: otp,
      email: email,
      securityCodeToken: securityToken,
    );
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.accountEmailUpdate,
      context: context,
      body: request.toJson(),
    );
    debugPrint('updateEmail-Response $response');
    hideLoader();
    if (response != null) {
      Get.off(() => MyAcDetailScreen());
    } else {
      showToast(1, msg: "Failed to Update Profile", context: context);
    }
  }
}
