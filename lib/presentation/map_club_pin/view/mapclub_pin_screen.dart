import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_text_widget.dart';

class MapclubPinScreen extends StatefulWidget {
  final Function(String)? function;
  final String? title;

  MapclubPinScreen({super.key, this.function,this.title
  });

  @override
  State<MapclubPinScreen> createState() => _MapclubPinScreenState();
}

class _MapclubPinScreenState extends State<MapclubPinScreen> {
  TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: AppColors.whiteColor,
        backgroundColor: AppColors.whiteColor,
        leadingWidth: 40,
        leading: Padding(
          padding: EdgeInsets.only(left: 10),
          child: InkWell(
            onTap: () {
              Get.back();
            },
            splashColor: AppColors.transparentColor,
            focusColor: AppColors.transparentColor,
            hoverColor: AppColors.transparentColor,
            highlightColor: AppColors.transparentColor,
            child: Icon(
              Icons.arrow_back_rounded,
              size: 20,
              color: AppColors.blackColor,
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 0),
              child: CustomText(
                widget.title??"MAPCLUB PIN",
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        titleSpacing: 5,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(30), // 👈 bottom height
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 47,
                bottom: 10,
                right: 15,
                top: 0,
              ),
              child: CustomText(
                L10Helper.of(context).forYourSecurity,
                fontSize: 12,
                color: AppColors.blackColor,
                fontWeight: FontWeight.w300,
                maxLines: 3,
              ),
            ),
          ),
        ),
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                L10Helper.of(context).enter6DigitPin,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 22),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 0, vertical: 16),
                height: 88,
                width: Get.width,
                decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(4)
                ),
                child: Center(
                  child: Container(

                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(4)
                    ),
                    width: 300,
                    child: PinCodeTextField(
                      focusNode: otpFocusNode,
                      autoDismissKeyboard: false,
                      controller: otpController,
                      length: 6,
                      appContext: context,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) {},
                      onSubmitted: (_) {
                        print('fgdhh');
                        // otpFocusNode.unfocus(); // This will close keyboard manually
                        //  Get.to(() => MyAcDetailScreen());
                        widget.function!(otpController.text);
                      },
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      backgroundColor: Colors.white,
                      animationType: AnimationType.fade,
                      enableActiveFill: true,
                      // autoUnfocus: false,
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: AppColors.blackColor,
                        fontWeight: FontWeight.w400,
                      ),
                      pinTheme: PinTheme(
                        fieldHeight: 56,
                        fieldWidth: 45,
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
                        activeColor: AppColors.themeColor,
                        selectedColor: AppColors.themeColor,
                        inactiveColor: AppColors.otpFillColor,
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: CustomText(
                  L10Helper.of(context).forgotPin,
                  fontWeight: FontWeight.w500,
                  height: 01,
                  textDecoration: TextDecoration.underline,
                  fontSize: 16,
                  color: AppColors.themeColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
