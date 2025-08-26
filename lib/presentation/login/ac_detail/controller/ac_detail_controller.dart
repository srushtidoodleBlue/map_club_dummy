import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/view/otp_verification_screen.dart';
import 'package:map_club_new/presentation/dashboard/controller/dashboard_controller.dart';
import 'package:map_club_new/presentation/login/view/login_screen.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:map_club_new/widgets/show_toast.dart';

import '../../../../const/app_constant.dart';
import '../../../../const/local_storage_constant.dart';
import '../../../../main.dart';
import '../../../../utiles/assets.dart';
import '../../../../widgets/custom_dialogs.dart';
import '../../../dashboard/view/dash_board_screen.dart';

class AcDetailController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confPassController = TextEditingController();
  TextEditingController fNameController = TextEditingController();
  TextEditingController lNameController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController gender = TextEditingController();
  TextEditingController referral = TextEditingController();
  String phoneNumber = "";
  String prefix = "";
  String verifiedEmail = "";
  String mobileVerificationToken = "";
  bool offerMApClub = false;
  bool visibility = true;
  bool visibilityConf = true;
  bool privacyPolicy = false;
  bool isEmailVerified = false;
  bool isReferralApply = false;
  dynamic selectedGender;
  String token = "";

  verifyEmail(BuildContext context) async {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      isToken: false,

      context: context,
      endPoint: APIS.emailAvailability,
      body: {'email': emailController.text.trim()},
      isLoader: true,
    );
    print('responnse.... $response');
    if (response != null) {
      if (response['success']) {
        token = response['data'][0];
        sendEmailOtp(contexxt: context);
        // isEmailVerified = true;
        // update(['emailVerified']);
      } else {
        showToast(
          1,
          msg: L10Helper.of(Get.context!).thisEmailAddressIsNotAvailable,
          context: context
        );
      }
    }
  }

  Future<DateTime?> selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(DateTime.now().year - 18),
      firstDate: DateTime(1900),
      lastDate: DateTime(DateTime.now().year - 18),
    );
    if (picked != null) {
      print("Selected date: $picked");
    }
    return picked;
  }

  sendEmailOtp({bool isNavigate = true,required BuildContext contexxt}) async {
    var response = await ApiCall.instance.postApiCall(

      endPoint: APIS.sendOTPEmail,

      context: contexxt,
      // showSuccess: true,
      body: {"token": token},
    );

    if (response != null) {
      if (response['success']) {
        if (isNavigate) {
          Get.to(
            () => OtpVerificationScreen(
              isEmail: true,
              resendOtp: () {
                sendEmailOtp(isNavigate: false,contexxt: contexxt);
              },
              otpVerification: (val) {
                emailOtpVerification(val,contexxt);
              },
            ),
          );
        }
      }
    }
    print('response... $response');
  }

  emailOtpVerification(String otp,BuildContext context) async {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.emailVerification,
      context: context,
      showSuccess: true,
      isLoader: true,
      body: {'securityToken': token, 'email': emailController.text, 'otp': otp},
    );
    if (response != null) {
      if (response['success']) {
        Get.back();
        isEmailVerified = true;
        verifiedEmail = emailController.text;
        update(['emailVerified']);
      }
    }
    print('reponse.. dta ... ${response}');
  }

  applyReferralCode(BuildContext context) async {
    showLoader();
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.applyReferral,
      context: context,
      isLoader: true,
      queryParams: {'code': referral.text},
    );
    print('response.... $response');
    if (response != null) {
      if (response['success']) {
        isReferralApply = true;
        update(['referral']);
      }
    }
  }

  login({String? ac, String? securityToken, String? countryPrefix,required BuildContext context}) async {
    showLoader();
    final encryptedPassword = encryptAES(
      passController.text.trim(),
      AppConstant.secretKey,
    );
    var response = await ApiCall.instance.postApiCall(
      isLoader: true,
      context: context,
      endPoint: APIS.login,
      body: {
        "account": ac,
        "password": encryptedPassword,
        "securityCodeToken": securityToken,
        "prefix": countryPrefix,
        "version": 2,
      },
    );
    print('response login....... $response');
    if (response != null) {
      if (response['success']) {
        localStorage.write(
          LocalStorageConstant.token,
          response['data'][0]['accessToken'],
        );
        localStorage.write(LocalStorageConstant.isLogin, true);
        customSuccessDialog(
          image: AppAssets.check,
          title: L10Helper.of(Get.context!).loginSuccessful,
          subTitle: L10Helper.of(Get.context!).youAreIn,
          isBtn: false,
        );
        Future.delayed(const Duration(seconds: 2), () {
          Get.offAll(() => const DashBoardScreen());
        });
      }
    }
  }
  register(BuildContext context) async {

    final encryptedPassword = encryptAES(
      passController.text.trim(),
      AppConstant.secretKey,
    );
    Map<String, dynamic> data =
    {
      "token": mobileVerificationToken,
      "id": null,
      "firstName": fNameController.text,
      "lastName": lNameController.text,
      "mobile": phoneNumber,
      "birthDate": dobController.text,
      "email": emailController.text,
      "gender": selectedGender['name'].toString().toUpperCase(),
      "password": encryptedPassword,
      "newsletterSubscription": offerMApClub,
      "joinLoyaltyProgram": true,
      "dataConsent": true,
      "prefix": prefix,
    };
  //   {
  //     "birthDate": "10/07/2000",
  //   "dataConsent": true,
  //   "email": "baswin08@yopmail.com",
  //   "firstName": "Aswin",
  //   "gender": "MALE",
  //   "id": null,
  //   "joinLoyaltyProgram": true,
  //   "lastName": "kumar",
  //   "mobile": "9360055492",
  //   "newsletterSubscription": true,
  //   "password": "sCntpta1Iu5aFvqV48sSYQ==",
  //   "prefix": "91",
  //   "token": mobileVerificationToken
  // };
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.registration,
      context: context,
      body: data,
      isLoader: true,
      showSuccess: true,
      successMessage: L10Helper.of(Get.context!).userRegisterSuccessFully,
    );
    print('registration response..$response');
    if (response['success']) {
      login(
        ac: phoneNumber,
        countryPrefix: prefix,
        context: context,
        securityToken: response['data'][0]['securityCodeToken'],
      );
    } else {
      if (response['error']['code'] == "REGISTRATION_TOKEN_EXPIRED") {
        Get.back();
        Get.back();
      }
    }
  }

  List<Map<String, dynamic>> genderList = [
    {'name': "Male", "id": 1},
    {'name': "Female", "id": 2},
  ];
}
