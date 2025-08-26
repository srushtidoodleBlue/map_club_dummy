import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/view/my_ac_detail_screen.dart';
import 'package:map_club_new/presentation/change_email/model/account_details_request.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:map_club_new/widgets/show_toast.dart';

import '../../../common_controller/country_model.dart';

class ChangeMobileController extends GetxController {
  TextEditingController phoneController = TextEditingController();
  CountryData? selectedCountry;

  updateMobileNumber(
    BuildContext context,
    String mobile,
    String otp,
    String securityToken,
  ) async {
    showLoader();
    final AccountDetailsRequest request = AccountDetailsRequest(
      verificationCode: otp,
      mobile: phoneController.text,
      securityCodeToken: securityToken,
      prefix: selectedCountry?.countryPrefix,
    );
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.accountMobileUpdate,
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
