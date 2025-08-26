import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/reset_password/controller/reset_password_controller.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/utiles/strings.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/validator.dart';


import '../../../widgets/common_widget.dart';
import '../../../widgets/custom_dialogs.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/mobie_not_registered_bottomsheet.dart';

class ResetPasswordScreen extends StatefulWidget {
  String? token;

  ResetPasswordScreen({super.key, this.token});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  ResetPasswordController controller = Get.put(ResetPasswordController());
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Align(alignment: Alignment.topRight, child: topTriangle()),
          Align(alignment: Alignment.bottomLeft, child: bottomTriangle()),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    // backArrowAuth(),
                    const SizedBox(
                      height: 50,
                    ),

                    /// Logo and welcome text
                    logoText(),

                    /// Password field
                    const SizedBox(
                      height: 24,
                    ),
                    passwordField(),
                    SizedBox(height: 8.h),

                    /// update Pass
                    CustomButton(
                      text: L10Helper
                          .of(context)
                          .updatePass,
                      onPressed: () {
                        hideKeyboard(context);
                        if (formKey.currentState!.validate()) {
                          controller.resetPassword(widget.token!,context);
                        }
                        //   customSuccessDialog(
                        //       btnFunction: () {
                        //         Get.back();
                        //         Get.back();
                        //       },
                        //       btnName: L10Helper.of(context).returnToLogin,
                        //       image: AppAssets.check,
                        //       title: L10Helper.of(context).passWordUpdate,
                        //       subTitle:
                        //           L10Helper.of(context).yourPassHasBeen);
                        // }
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget logoText() {
    return Column(
      children: [
        Image.asset(
          AppAssets.appLogo,
          width: 33,
          height: 33,
        ),
        SizedBox(
          height: 20,
        ),
        CustomText(
          L10Helper
              .of(context)
              .resetPassword,
          fontSize: 17.sp,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(
          height: 4,
        ),
        CustomText(
            L10Helper
                .of(context)
                .createNewPass,
            fontWeight: FontWeight.w400,
            fontSize: 12,
            maxLines: 2,
            textAlign: TextAlign.center,
            color: AppColors.borderColor
        )
      ],
    );
  }

  Widget passwordField() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          GetBuilder<ResetPasswordController>(
              id: 'visibility',
              builder: (controller) {
                return CustomTextField(
                  controller.newPassController,
                  hintText: L10Helper
                      .of(context)
                      .enterYourPassword,
                  labelText: L10Helper
                      .of(context)
                      .newPassword,
                  isLabel: true,
                  keyName: 'text_field_res_new',
                  isObSecure: controller.newVisibility,
                  validator: (val) => AppValidators.passwordValidator(val),
                  suffixIcon: InkWell(
                    onTap: () {
                      controller.newVisibility = !controller.newVisibility;
                      controller.update(['visibility']);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GetBuilder<ResetPasswordController>(
                          id: 'visibility',
                          builder: (controller) {
                            return Image.asset(
                              (controller.newVisibility)
                                  ? AppAssets.visibilityOff
                                  : AppAssets.visibilityOn,
                              height: 20,
                            );
                          }
                      ),
                    ),
                  ),
                  keyboardType: TextInputType.visiblePassword,
                );
              }
          ),
          const SizedBox(
            height: 20,
          ),
          GetBuilder<ResetPasswordController>(
              id: 'visibility',
              builder: (controller) {
                return CustomTextField(
                  controller.confPassController,
                  hintText: L10Helper
                      .of(context)
                      .enterYourPassword,
                  labelText: L10Helper
                      .of(context)
                      .confirmPass,
                  isLabel: true,

                  keyName: 'text_field_res_new',
                  isObSecure: controller.confVisibility,
                  validator: (val) =>
                      AppValidators.confirmPasswordValidator(
                          val, controller.newPassController.text),
                  suffixIcon: InkWell(
                    onTap: () {
                      controller.confVisibility = !controller.confVisibility;
                      controller.update(['visibility']);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Image.asset(
                        (controller.confVisibility)
                            ? AppAssets.visibilityOff
                            : AppAssets.visibilityOn,
                        height: 20,
                      ),
                    ),
                  ),
                  keyboardType: TextInputType.visiblePassword,
                );
              }
          ),
        ],
      ),
    );
  }
}
