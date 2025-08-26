import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/country_model.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/signup/view/create_password_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/utiles/validator.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';

class SignupController extends GetxController {
  TextEditingController phoneController = TextEditingController();
  bool visibility = false;
  String? otpValidationMsg;
  CountryData ?selectedCountry;
  TextEditingController otpController = TextEditingController();
  late Timer timer;
  int secondsRemaining = 30;

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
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
    startTimer();
    Get.dialog(
        barrierDismissible: false,
        Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 7.w),
          child: Container(
            constraints: const BoxConstraints(maxHeight: 300,minHeight: 90),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 7.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      CustomText(
                        L10Helper.of(Get.context!).otpVerification,
                        color: context.theme.textTheme.labelLarge!.color,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      CustomText(
                        L10Helper.of(Get.context!).yourVerificationCode,
                        color: context.theme.textTheme.bodySmall!.color,
                        maxLines: 4,
                        textAlign: TextAlign.center,
                        fontSize: (2.9).w,
                        fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        width: 170,
                        height: 40,
                        child: PinCodeTextField(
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
                              color: context.theme.textTheme.bodyMedium!.color,
                              fontWeight: FontWeight.w400),
                          pinTheme: PinTheme(
                            fieldHeight: 39,
                            fieldWidth: 34,
                            shape: PinCodeFieldShape.box,
                            activeFillColor:
                                AppColors.otpFillColor,
                            selectedFillColor:
                                AppColors.otpFillColor,
                            inactiveFillColor:
                                AppColors.otpFillColor,
                            borderRadius: BorderRadius.circular(5),
                            borderWidth: 0.7,
                            activeBorderWidth: 0.7,
                            selectedBorderWidth: 0.7,
                            activeColor: AppColors.otpFillColor,
                            selectedColor: context.theme.primaryColor,
                            inactiveColor:
                                AppColors.otpFillColor,
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      GetBuilder<SignupController>(
                        id: 'verifyDone',
                        builder: (controller) {
                          return Visibility(
                            visible: otpValidationMsg != null,
                            child: Center(
                              child: Container(
                                width: 170,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 5,
                                  ),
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
                          otpValidationMsg =
                              AppValidators.validateOtp(otpController.text);
                          update(['verifyDone']);
                          if (otpValidationMsg == null) {
                            Get.back();
                            Get.to(() => const CreatePasswordScreen());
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
                          const SizedBox(
                            width: 1,
                          ),
                          GetBuilder<SignupController>(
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
                                          textDecoration: TextDecoration.underline,
                                          fontSize: 9.sp,
                                          color: context.theme.primaryColor,
                                        ),
                                      );
                              }),
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 12, right: 12),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: (){
                        Get.back();
                      },
                      child: Image.asset(
                        AppAssets.close1,
                        height: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )).then((val) {
      timer.cancel();
    });
  }
}
