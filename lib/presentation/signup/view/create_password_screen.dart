import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/signup/controller/create_password_controller.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/validator.dart';
import '../../../widgets/Common_widget.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_dialogs.dart';
import '../../../widgets/custom_function.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/custom_text_widget.dart';

class CreatePasswordScreen extends StatefulWidget {
  const CreatePasswordScreen({super.key});

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  CreatePassWordController controller = Get.put(CreatePassWordController());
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
                    backArrowAuth(),
                    const SizedBox(
                      height: 10,
                    ),

                    /// Logo and welcome text
                    logoText(),

                    /// Password field
                    const SizedBox(
                      height: 35,
                    ),
                    passwordField(),
                    SizedBox(height: 8.h),

                    /// update Pass
                    CustomButton(
                      text: L10Helper.of(context).createAc,
                      onPressed: () {
                        hideKeyboard(context);
                        if (formKey.currentState!.validate()) {
                          customSuccessDialog(
                              btnFunction: () {},
                              btnName: L10Helper.of(context).returnToLogin,
                              image: AppAssets.check,
                              title: L10Helper.of(context).passWordUpdate,
                              subTitle:
                                  L10Helper.of(context).yourPassHasBeen);
                        }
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
          width: Get.width * 0.09,
          height: Get.width * 0.09,
        ),
        SizedBox(
          height: Get.height * 0.04,
        ),
        CustomText(
          L10Helper.of(context).joinTheClub,
          fontSize: 17.sp,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(
          height: 5,
        ),
        CustomText(
          L10Helper.of(context).enterYourPassTo,
          fontWeight: FontWeight.w400,
          fontSize: (2.8).w,
          color: context.theme.inputDecorationTheme.border!.borderSide.color,
        )
      ],
    );
  }

  Widget passwordField() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomTextField(
            controller.newPassController,
            hintText: L10Helper.of(context).enterANewPass,
            labelText: L10Helper.of(context).createAPass,
            isLabel: true,
            keyName: 'text_field_res_new',
            infoText: L10Helper.of(context).passInfo,
            isObSecure: controller.newVisibility,
            validator: (val) => AppValidators.passwordValidator(val),
            suffixIcon: InkWell(
              onTap: () {
                controller.newVisibility = !controller.newVisibility;
                controller.update(['visibility']);
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Image.asset(
                  (controller.newVisibility)
                      ? AppAssets.visibilityOff
                      : AppAssets.visibilityOn,
                  height: 20,
                ),
              ),
            ),
            keyboardType: TextInputType.visiblePassword,
          ),
          const SizedBox(
            height: 20,
          ),
          CustomTextField(
            controller.confPassController,
            hintText: L10Helper.of(context).reEnterYourPass,
            labelText: L10Helper.of(context).confirmPass,
            infoText: L10Helper.of(context).passInfo,
            isLabel: true,
            keyName: 'text_field_res_new',
            isObSecure: controller.confVisibility,
            validator: (val) => AppValidators.confirmPasswordValidator(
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
          ),
        ],
      ),
    );
  }
}
