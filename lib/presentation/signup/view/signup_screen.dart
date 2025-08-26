import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/lannguage_controller.dart';
import 'package:map_club_new/common_controller/select_country_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/utiles/validator.dart';
import 'package:map_club_new/widgets/common_cached_network.dart';
import 'package:map_club_new/widgets/common_widget.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../controller/signup_controller.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  LanguageController languageController = Get.put(LanguageController());
  SignupController controller = Get.put(SignupController());
  GlobalKey<FormState> formKey = GlobalKey();
  SelectCountryController selectCountryController = Get.put(
    SelectCountryController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        child: Stack(
          children: [
            Align(alignment: Alignment.topRight, child: topTriangle()),
            Align(alignment: Alignment.bottomLeft, child: bottomTriangle()),
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      backArrowAuth(),
                      const SizedBox(height: 10),

                      /// Logo and welcome text
                      logoWelcomeText(),

                      /// inputFields
                      SizedBox(height: 5.h),

                      /// Mobile No field
                      inputField(),

                      SizedBox(height: 8.h),

                      /// continue button
                      CustomButton(
                        text: L10Helper.of(context).continue1,
                        onPressed: () {
                          hideKeyboard(context);
                          controller.showOtpVerificationDialog(context);
                          if (formKey.currentState!.validate()) {}
                        },
                        keyName: 'btn_continue',
                      ),

                      /// Social media Login
                      socialMediaLogin(),

                      SizedBox(height: 3.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget socialMediaLogin() {
    return Column(
      children: [
        SizedBox(height: (3.5).h),
        Row(
          children: [
            const Expanded(
              child: Divider(color: AppColors.borderColor, indent: 8),
            ),
            const SizedBox(width: 15),
            CustomText(
              L10Helper.of(context).signupWith,
              fontSize: 12.sp,
              color: AppColors.lightBlack,
            ),
            const SizedBox(width: 15),
            const Expanded(
              child: Divider(color: AppColors.borderColor, endIndent: 8),
            ),
          ],
        ),
        SizedBox(height: (3.5).h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(19),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(11),
                  child: Image.asset(AppAssets.google),
                ),
              ),
            ),
            const SizedBox(width: 20),
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(19),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(11),
                  child: Image.asset(AppAssets.faceBook),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 5.h),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomText(
              L10Helper.of(context).alreadyHaveAnAc,
              fontSize: 12,
              color: AppColors.blackColor,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(width: 5),
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: CustomText(
                L10Helper.of(context).login,
                fontSize: 12,
                textDecoration: TextDecoration.underline,
                color: AppColors.themeColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget inputField() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomTextField(
            controller.phoneController,
            keyName: 'txt_field_sig_mobile',
            isLabel: true,
            keyboardType: TextInputType.phone,
            validator: (val) => AppValidators.validateMobile(
              value: val ?? '',
              countryCode: controller.selectedCountry!.countryCode,
            ),
            prefixIcon: GestureDetector(
              onTap: () {
                hideKeyboard(context);
                selectCountryController.selectCountryDialog(
                  selectedCountry: controller.selectedCountry,
                  onSelectCountry: (val) {
                    controller.selectedCountry = val;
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
                  constraints: BoxConstraints(maxWidth: 100, minWidth: 40),
                  height: 30,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 35,
                        child: CustomCachedNetwork(
                          imageUrl: controller.selectedCountry!.countryFlag,
                          key: ValueKey(
                            controller.selectedCountry!.countryFlag,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      CustomText(
                        controller.selectedCountry!.countryCode,
                        color: context.theme.textTheme.titleLarge!.color,
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.blackColor,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            labelText: L10Helper.of(context).mobileNo,
            hintText: L10Helper.of(context).enterYourMobile,
          ),
        ],
      ),
    );
  }

  Widget logoWelcomeText() {
    return Column(
      children: [
        Image.asset(
          AppAssets.appLogo,
          width: Get.width * 0.09,
          height: Get.width * 0.09,
        ),
        SizedBox(height: Get.height * 0.04),
        CustomText(
          L10Helper.of(context).joinTheClub,
          fontSize: 17.sp,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 5),
        CustomText(
          L10Helper.of(context).enterYourMobileNo,
          fontWeight: FontWeight.w400,
          fontSize: (2.8).w,
          color: context.theme.inputDecorationTheme.border!.borderSide.color,
        ),
      ],
    );
  }
}
