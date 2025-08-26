import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/common_controller/country_model.dart';
import 'package:map_club_new/const/app_constant.dart';
import 'package:map_club_new/const/local_storage_constant.dart';
import 'package:map_club_new/main.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/view/otp_verification_screen.dart';
import 'package:map_club_new/presentation/dashboard/view/dash_board_screen.dart';
import 'package:map_club_new/presentation/login/ac_detail/view/ac_detail_screen.dart';
import 'package:map_club_new/widgets/common_cached_network.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';
import '../../../common_controller/localization_helper.dart';
import '../../../common_controller/select_country_controller.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../utiles/validator.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_dialogs.dart';
import '../../../widgets/custom_function.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/mobie_not_registered_bottomsheet.dart';
import '../../reset_password/view/reset_password_screen.dart';

class LoginController extends GetxController {
  TextEditingController phoneController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  String? securityToken;
  SelectCountryController selectCountryController = Get.put(
    SelectCountryController(),
  );
  GlobalKey<FormState> formKeyVerifyOtp = GlobalKey();
  bool visibility = true;
  CountryData? selectedCountry;

  String? otpValidationMsg;
  TextEditingController otpController = TextEditingController();
  late Timer timer;
  bool verifyComplete = false;
  int secondsRemaining = 30;
  bool isMobile = true;

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  verifyMobile(BuildContext context, {bool isFromForgetPass = false}) async {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      isLoader: true,
      showError: false,
      endPoint: APIS.verification,
      context: context,
      queryParams: {
        "account": (isMobile)
            ? phoneController.text.trim()
            : emailController.text.trim(),
        "prefix": selectedCountry!.countryPrefix,
      },
    );
    if (response != null) {
      if (response['success']) {
        verifyComplete = true;
        update(['verifyDone']);
        if(isFromForgetPass){
          forgetPassDialog(context);


        }
      } else {
        verifyComplete = false;
        update(['verifyDone']);
        print('else...........');
        Fluttertoast.cancel();

        mobileISNotRegistered(() {
          if (isMobile) {
            sendOTP(contex: context);
          } else {
            isMobile = true;
            update(['isMobile']);
          }
        });

        // showOtpVerificationDialog(context);
      }
    }

    print('response......... $response');
  }

  verifyOtp(String verificationCode,BuildContext context) async {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      context: context,

      endPoint: APIS.verifyOTP,
      isLoader: true,
      //showSuccess: true,
      successMessage: L10Helper.of(Get.context!).otpSent,
      body: {
        "account": phoneController.text.trim(),
        "verificationCode": verificationCode,
        "prefix": selectedCountry!.countryPrefix,
      },
    );
    print('response verify otp......... $response');
    if (response != null) {
      if (response['success']) {
        Get.off(
          () => AccountDetailInfoScreen(
            prefix: selectedCountry!.countryPrefix,
            mobileNo: phoneController.text.trim(),
            mobileVerificationToken: response['data'][0]['token'],
          ),
        );
      }
    }
  }

  String mobileVerificationToken = "";

  sendOTP({bool? isNavigate = true,required BuildContext contex}) async {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.sendOtp,
      context: contex,
      queryParams: {'channel': "WHATSAPP"},
      body: {
        'account': phoneController.text,
        "prefix": selectedCountry!.countryPrefix,
      },
      isLoader: true,
    );
    if (isNavigate!) {
      Get.to(
        () => OtpVerificationScreen(
          otpVerification: (val) {
            verifyOtp(val,contex);
          },
          resendOtp: () {
            sendOTP(isNavigate: false,contex: contex);
          },
        ),
      );
    }

    print('response....... $response');
    print('response....$response');
  }

  void startTimer() {
    print('started.........');
    secondsRemaining = 30;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
      } else {
        timer.cancel();
      }
      update(['second']);
    });
  }

  void resendCode() {
    startTimer();
  }

  showOtpVerificationDialog(BuildContext context) {
    otpController = TextEditingController();
    otpValidationMsg = null;
    startTimer();
    Get.dialog(
      barrierDismissible: false,
      Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 7.w),
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (c, v) {},
          child: Container(
            constraints: const BoxConstraints(maxHeight: 300, minHeight: 90),
            // width: Get.width * 0.82,
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 7.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 40),
                      CustomText(
                        L10Helper.of(Get.context!).otpVerification,
                        color: context.theme.textTheme.labelLarge!.color,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                      const SizedBox(height: 2),
                      CustomText(
                        L10Helper.of(Get.context!).yourVerificationCode,
                        color: context.theme.textTheme.bodySmall!.color,
                        maxLines: 4,
                        textAlign: TextAlign.center,
                        fontSize: (2.9).w,
                        fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: 170,
                        height: 40,
                        child: GetBuilder<LoginController>(
                          id: 'verifyDone',
                          builder: (controller) {
                            return PinCodeTextField(
                              controller: otpController,
                              length: 4,
                              appContext: context,
                              onChanged: (_) {},
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              backgroundColor: Colors.white,
                              animationType: AnimationType.fade,
                              enableActiveFill: true,
                              textStyle: TextStyle(
                                fontSize: 16,
                                color:
                                    context.theme.textTheme.bodyMedium!.color,
                                fontWeight: FontWeight.w400,
                              ),
                              pinTheme: PinTheme(
                                fieldHeight: 39,
                                fieldWidth: 34,
                                shape: PinCodeFieldShape.box,
                                activeFillColor: AppColors.otpFillColor,
                                selectedFillColor: AppColors.otpFillColor,
                                inactiveFillColor: AppColors.otpFillColor,
                                borderRadius: BorderRadius.circular(5),
                                borderWidth: 0.7,
                                activeBorderWidth: 0.7,
                                errorBorderWidth: 0.7,
                                disabledBorderWidth: 0.7,
                                inactiveBorderWidth: 0.7,
                                selectedBorderWidth: 0.7,
                                activeColor: otpValidationMsg == null
                                    ? AppColors.otpFillColor
                                    : AppColors.errorColor,
                                selectedColor: otpValidationMsg == null
                                    ? AppColors.otpFillColor
                                    : AppColors.errorColor,
                                inactiveColor: otpValidationMsg == null
                                    ? AppColors.otpFillColor
                                    : AppColors.errorColor,
                              ),
                              keyboardType: TextInputType.number,
                            );
                          },
                        ),
                      ),
                      GetBuilder<LoginController>(
                        id: 'verifyDone',
                        builder: (controller) {
                          return Visibility(
                            visible: otpValidationMsg != null,
                            child: Center(
                              child: Container(
                                width: 170,
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: CustomText(
                                      otpValidationMsg,
                                      fontSize: 11,
                                      color: AppColors.errorColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 15),
                      CustomButton(
                        text: L10Helper.of(context).verifyOTP,
                        onPressed: () {
                          otpValidationMsg = AppValidators.validateOtp(
                            otpController.text,
                          );
                          verifyComplete = true;
                          update(['verifyDone']);
                          if (otpValidationMsg == null) {
                            Get.back();
                          }
                        },
                        keyName: "btn_verify_otp",
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomText(
                            L10Helper.of(context).dontReceiveCode,
                            fontSize: 9.sp,
                          ),
                          const SizedBox(width: 1),
                          GetBuilder<LoginController>(
                            id: 'second',
                            builder: (controller) {
                              return (secondsRemaining > 0)
                                  ? Row(
                                      children: [
                                        CustomText(
                                          L10Helper.of(context).resendCode,
                                          fontSize: 9.sp,
                                          color: context.theme.primaryColor,
                                        ),
                                        Container(
                                          width: 20.sp,
                                          // color: Colors.yellow,
                                          child: CustomText(
                                            " $secondsRemaining",
                                            fontSize: 9.sp,
                                            color: context.theme.primaryColor,
                                          ),
                                        ),
                                      ],
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        resendCode();
                                      },
                                      child: CustomText(
                                        L10Helper.of(context).resend,
                                        textDecoration:
                                            TextDecoration.underline,
                                        fontSize: 9.sp,
                                        color: context.theme.primaryColor,
                                      ),
                                    );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20, right: 20),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Image.asset(AppAssets.close1, height: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).then((val) {
      timer.cancel();
    });
  }

  sendOtpForResetPas({bool isNavigate = true,required BuildContext context}) async {
    showLoader();

    var response = await ApiCall.instance.postApiCall(
      context: context,

      endPoint: APIS.resetPassOTP,
      isLoader: true,
      queryParams: {"channel": "WHATSAPP"},
      body: {
        "mobile": isMobile
            ? phoneController.text.trim()
            : emailController.text.trim(),
        "prefix": selectedCountry!.countryPrefix!,
      },
    );

    print('response........ $response');
    if (response != null) {
      if (response['success']) {
        if (isNavigate) {
          Get.to(
            () => OtpVerificationScreen(
              resendOtp: () {
                sendOtpForResetPas(isNavigate: false,context: context);
              },
              otpVerification: (val) {
                verifyResetPass(val,context);
              },
            ),
          );
        }
        // Get.back();
        // Get.to(() => const ResetPasswordScreen());
      }
    }
  }

  String? restPassToken;

  verifyResetPass(String val,BuildContext context) async {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.resetOtpVerify,
     context: context,
     // showSuccess: true,

      isLoader: true,
      successMessage: L10Helper.of(Get.context!).otpSent,
      body: {
        "mobile": isMobile
            ? phoneController.text.trim()
            : emailController.text.trim(),
        "otp": val,
        "prefix": selectedCountry!.countryPrefix,
      },
    );
    print('response  verify otp......... $response');
    if (response != null) {
      if (response['success']) {
        restPassToken = response['data'][0]['token'];
        Get.off(() => ResetPasswordScreen(token: restPassToken));
      } else {
        restPassToken = "";
      }
    }
  }

  forgetPassDialog(BuildContext context) {
    Get.dialog(
      barrierDismissible: false,
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Form(
                  key: formKeyVerifyOtp,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 47),
                      CustomText(
                        L10Helper.of(Get.context!).oopsForgetPass,
                        fontSize: 20,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w500,
                        color: Get.context!.theme.textTheme.labelLarge!.color,
                      ),
                      const SizedBox(height: 6),
                      CustomText(
                        L10Helper.of(Get.context!).pleaseInput,
                        color: Get.context!.theme.textTheme.bodySmall!.color,
                        fontSize: 10,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        phoneController,
                        keyName: 'txt_field_log_mobile',
                        labelFontSize: 14,
                        readOnly: true,
                        isLabel: true,
                        keyboardType: TextInputType.phone,
                        validator: (val) => AppValidators.validateMobile(
                          value: phoneController.text ?? '',
                          countryCode: selectedCountry!.countryCode,
                        ),
                        // topPadding: 13,
                        prefixIcon: GetBuilder<LoginController>(
                          id: 'country',
                          builder: (controller) {
                            return GestureDetector(
                              onTap: () async {
                                hideKeyboard(Get.context!);
                                await selectCountryController
                                    .selectCountryDialog(
                                      selectedCountry: selectedCountry,
                                      onSelectCountry: (val) {
                                        selectedCountry = val;
                                        controller.update(['country']);
                                      },
                                    );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: AppColors.selectedBgColor,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  constraints: const BoxConstraints(
                                    maxWidth: 100,
                                    minWidth: 40,
                                  ),
                                  height: 30,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Container(
                                        height: 18,
                                        child: CustomCachedNetwork(
                                          imageUrl:
                                              selectedCountry!.countryFlag!,
                                          key: ValueKey(
                                            selectedCountry!.countryFlag!,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      CustomText(
                                        selectedCountry!.countryCode,
                                        color: Get
                                            .context!
                                            .theme
                                            .textTheme
                                            .titleLarge!
                                            .color,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: AppColors.blackColor,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        labelText: L10Helper.of(Get.context!).mobileNo,
                        hintText: L10Helper.of(Get.context!).enterYourMobile,
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: CustomButton(
                          text: L10Helper.of(Get.context!).verifyOTP,
                          onPressed: () {
                            if (formKeyVerifyOtp.currentState!.validate()) {
                              sendOtpForResetPas(context: context);
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20, top: 20),
                      child: Image.asset(
                        AppAssets.close1,
                        height: 24,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  verifyGuest(BuildContext context) async {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.guestValidate,
      showError: false,
      isLoader: true,
      context: context,
      body: {
        "account": (isMobile) ? phoneController.text : emailController.text,
        "prefix": selectedCountry!.countryPrefix,
      },
    );
    print('response........ $response');
    if (response != null) {
      if (response['success']) {
        if (response['data'][0]['isRecognizedDevice']) {
          securityToken = response['data'][0]['securityCodeToken'];
          login(context);
        } else {
          sendOtpForDeviceVerification(contexxt: context);
        }
      } else {
        if (response['error']['code'] == "MEMBER_NOT_FOUND_INTL") {
          verifyComplete = false;
          update(['verifyDone']);
          mobileISNotRegistered(() {
            if (isMobile) {
              sendOTP(contex: context);
            } else {
              isMobile = true;
              update(['isMobile']);
            }
          });
        }
      }
    }
  }

  sendOtpForDeviceVerification({bool isNavigate = true,required BuildContext contexxt}) async {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.sendOtpForDeviceVerification,
      isLoader: true,
      context: contexxt,
      queryParams: {"channel": "WHATSAPP"},
      body: {
        "mode": isMobile ? "whatsapp" : "sms",
        "action": isMobile ? "LOGIN_MOBILE" : "LOGIN_EMAIL",
        "account": isMobile ? phoneController.text : emailController.text,
        "prefix": selectedCountry!.countryPrefix,
      },
    );
    if (response != null) {
      if (response['success']) {
        if (isNavigate) {
          Get.to(
            () => OtpVerificationScreen(
              isSMS: true,
              resendOtp: () {
                sendOtpForDeviceVerification(isNavigate: false,contexxt: contexxt);
              },
              otpVerification: (val) {
                verifyOtpForDevice(val,contexxt);
              },
            ),
          );
        }
      }
    }
    print('response........... $response');
  }

  verifyOtpForDevice(String otp,BuildContext context) async {
    var response = await ApiCall.instance.postApiCall(
      context: context,

      endPoint: APIS.verifyOtpForDeviceVerification,
      body: {
        "otp": otp,
        "account": isMobile ? phoneController.text : emailController.text,
        "prefix": selectedCountry!.countryPrefix,
      },
    );
    print('response verify device......... $response');
    if (response != null) {
      if (response['success']) {
        securityToken = response['data'][0]['securityCodeToken'];
        Get.back();
        login(context);
      }
    }
  }

  login(BuildContext contexxt) async {
    showLoader();
    final encryptedPassword = encryptAES(
      passController.text.trim(),
      AppConstant.secretKey,
    );
    var response = await ApiCall.instance.postApiCall(
      isLoader: true,
      context: contexxt,
      endPoint: APIS.login,
      body: {
        "account": isMobile ? phoneController.text : emailController.text,
        "password": encryptedPassword,
        "securityCodeToken": securityToken,
        "prefix": selectedCountry!.countryPrefix,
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
}
