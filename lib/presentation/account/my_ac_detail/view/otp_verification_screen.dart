import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';
import '../../../../common_controller/localization_helper.dart';
import '../../../../utiles/colors.dart';
import '../../../../widgets/custom_text_widget.dart';
import '../controller/my_ac_controller.dart';
import 'my_ac_detail_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  Function? resendOtp;
  bool isSMS;
  bool isEmail;
  final Function(String)? otpVerification; // function taking String (OTP)

  OtpVerificationScreen({
    super.key,
    this.resendOtp,
    this.otpVerification,
    this.isEmail = false,
    this.isSMS = false,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  MyAccountController controller = Get.put(MyAccountController());
  TextEditingController otpController = TextEditingController();
  String? otpValidationMsg;
  final FocusNode otpFocusNode = FocusNode();
  int secondsRemaining = 39;
  late Timer timer;

  void startTimer() {
    print('started.........');
    secondsRemaining = 30;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
      } else {
        timer.cancel();
      }
      controller.update(['second']);
    });
  }

  void resendCode() {

    otpController.clear();
    startTimer();
    widget.resendOtp!();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).otpVerification),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
              CustomText(
                L10Helper.of(context).pleaseEnterTheVerificationCode,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 20),
              CustomText(
                (widget.isEmail)
                    ? L10Helper.of(context).theOtpCodeEmail
                    : (widget.isSMS)
                    ? L10Helper.of(context).theOtpCodeSMS
                    : L10Helper.of(context).theOtpCodeWhatsapp,
                fontSize: 12,
                color: AppColors.blackColor,
                maxLines: 3,
                fontWeight: FontWeight.w300,
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 0, vertical: 16),
                height: 88,
                width: Get.width,
                decoration: BoxDecoration(color: AppColors.whiteColor),
                child: Center(
                  child: Container(
                    width: 260,
                    color: Colors.green,
                    child: PinCodeTextField(
                      focusNode: otpFocusNode,
                      autoDismissKeyboard: false,
                      controller: otpController,
                      length: 4,
                      appContext: context,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) {},
                      onSubmitted: (_) {
                        print('fgdhh');
                        // otpFocusNode.unfocus(); // This will close keyboard manually
                        //  Get.to(() => MyAcDetailScreen());
                        widget.otpVerification!(otpController.text);
                      },
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      backgroundColor: Colors.white,
                      animationType: AnimationType.fade,
                      enableActiveFill: true,
                      // autoUnfocus: false,
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: context.theme.textTheme.bodyMedium!.color,
                        fontWeight: FontWeight.w400,
                      ),
                      pinTheme: PinTheme(
                        fieldHeight: 56,
                        fieldWidth: 56,
                        shape: PinCodeFieldShape.box,
                        activeFillColor: AppColors.otpFillColor,
                        selectedFillColor: AppColors.otpFillColor,
                        inactiveFillColor: AppColors.otpFillColor,
                        borderRadius: BorderRadius.circular(12),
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
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.center,
                child: CustomText(
                  L10Helper.of(context).dontReceiveCode,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 4),
              Center(
                child: GetBuilder<MyAccountController>(
                  id: 'second',
                  builder: (controller) {
                    return (secondsRemaining > 0)
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomText(
                                L10Helper.of(context).resendNewCode,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF6B7280),
                              ),
                              Container(
                                //  width: 47,
                                child: CustomText(
                                  " 00:$secondsRemaining",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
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
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
