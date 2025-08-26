import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/lannguage_controller.dart';
import 'package:map_club_new/presentation/login/controller/login_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/utiles/validator.dart';
import 'package:map_club_new/widgets/common_cached_network.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:map_club_new/widgets/custom_loader.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';
import 'package:sizer/sizer.dart';
import '../../../common_controller/localization_helper.dart';
import '../../../common_controller/select_country_controller.dart';
import '../../../widgets/common_widget.dart';
import '../../../widgets/custom_dialogs.dart';
import '../../../widgets/custom_switch.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  LanguageController languageController = Get.put(LanguageController());
  LoginController controller = Get.put(LoginController());
  GlobalKey<FormState> formKey = GlobalKey();
  SelectCountryController selectController = Get.put(SelectCountryController());
 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((_){
       controller.selectedCountry=selectController.allCountryData.where((ele)=>ele.countryPrefix=="91").first;
       selectController.selectedCountryData=controller.selectedCountry;

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        child: SafeArea(
          child: Stack(
            children: [
              topTriangle(),
              bottomTriangle(),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: GetBuilder<SelectCountryController>(
                    id: 'isLoading',
                    builder: (selectedCountry) {
                      if (!selectedCountry.isLoading) {
                        controller.selectedCountry ??=
                            selectedCountry.countryPop.first;
                      }
                      return (selectedCountry.isLoading)
                          ? CustomLoader()
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(height: (4).h),

                                /// Logo and welcome text
                                logoWelcomeText(),
                                SizedBox(height: (4).h),

                                /// switch
                                GetBuilder<LoginController>(
                                  id: 'isMobile',
                                  builder: (controller) {
                                    return SmoothToggleSwitch(
                                      onBtn2: () {
                                        controller.isMobile = false;
                                        controller.update(['isMobile']);
                                      },
                                      onBtn1: () {
                                        controller.isMobile = true;
                                        controller.update(['isMobile']);
                                      },
                                      isBtn1Selected: controller.isMobile,
                                    );
                                  },
                                ),

                                /// inputFields
                                SizedBox(height: (2.4).h),

                                /// Mobile No field
                                inputField(),

                                SizedBox(height: (1.8).h),

                                /// Login button
                                CustomButton(
                                  text:
                                      "${L10Helper.of(context).login}/${L10Helper.of(context).signUp}",
                                  onPressed: () {


                                    if (formKey.currentState!.validate()) {
                                      hideKeyboard(context);
                                      if (!controller.verifyComplete) {
                                        controller.verifyMobile(context);
                                      } else {
                                        controller.verifyGuest(context);
                                      }
                                    }
                                  },
                                  keyName: 'btn_login',
                                ),

                                /// Social media Login
                                socialMediaLogin(),

                                SizedBox(height: 3.h),
                              ],
                            );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget socialMediaLogin() {
    return Column(
      children: [
        SizedBox(height: 24),
        Row(
          children: [
            const Expanded(
              child: Divider(color: AppColors.borderColor, indent: 8),
            ),
            const SizedBox(width: 15),
            CustomText(
              L10Helper.of(context).continueWith,
              fontSize: 14,
              color: AppColors.lightBlack,
              fontWeight: FontWeight.w400,
            ),
            const SizedBox(width: 15),
            const Expanded(
              child: Divider(color: AppColors.borderColor, endIndent: 8),
            ),
          ],
        ),
        SizedBox(height: 16),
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
        // SizedBox(height: 5.h),
        // Row(
        //   mainAxisSize: MainAxisSize.min,
        //   children: [
        //     CustomText(
        //       L10Helper.of(context).newToMapClub,
        //       fontSize: 12,
        //       color: AppColors.blackColor,
        //       fontWeight: FontWeight.w500,
        //     ),
        //     const SizedBox(
        //       width: 5,
        //     ),
        //     GestureDetector(
        //       onTap: () {
        //         Get.to(() => const SignupScreen());
        //       },
        //       child: CustomText(
        //         L10Helper.of(context).signUp,
        //         fontSize: 12,
        //         textDecoration: TextDecoration.underline,
        //         color: AppColors.themeColor,
        //         fontWeight: FontWeight.w400,
        //       ),
        //     ),
        //   ],
        // ),
      ],
    );
  }

  Widget inputField() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          GetBuilder<LoginController>(
            id: 'isMobile',
            builder: (controller) {
              return (controller.isMobile)
                  ? CustomTextField(
                      controller.phoneController,
                      keyName: 'txt_field_log_mobile',
                      isLabel: true,
                      // topPadding: 13,
                      keyboardType: TextInputType.phone,
                      validator: (val) => AppValidators.validateMobile(
                        value: controller.phoneController.text ?? '',
                        countryCode: controller.selectedCountry!.countryCode,
                      ),
                      prefixIcon: GestureDetector(
                        onTap: () {
                          hideKeyboard(context);
                          selectController.selectCountryDialog(
                            selectedCountry: controller.selectedCountry,
                            onSelectCountry: (val) {
                              controller.selectedCountry = val;
                              print(
                                'val....${controller.selectedCountry!.countryCode}',
                              );
                              controller.update(['changeCountry']);
                            },
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 9,
                          ),
                          child: GetBuilder<LoginController>(
                            id: 'changeCountry',
                            builder: (controller) {
                              print(
                                'cont... ${controller.selectedCountry!.countryCode}',
                              );
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.selectedBgColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                constraints: const BoxConstraints(
                                  maxWidth: 100,
                                  minWidth: 40,
                                ),
                                height: 24,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SizedBox(
                                      width: 22,
                                      child: CustomCachedNetwork(
                                        imageUrl: controller
                                            .selectedCountry!
                                            .countryFlag!,
                                        key: ValueKey(
                                          controller
                                              .selectedCountry!
                                              .countryFlag!,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    CustomText(
                                      "+${controller.selectedCountry!.countryPrefix}",
                                      color: context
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
                              );
                            },
                          ),
                        ),
                      ),
                      labelText: L10Helper.of(context).mobileNo,
                      hintText: L10Helper.of(context).enterYourMobile,
                    )
                  : CustomTextField(
                      controller.emailController,
                      keyName: 'txt_field_log_email',
                      isLabel: true,
                      keyboardType: TextInputType.emailAddress,
                      validator: (val) => AppValidators.emailValidator(controller.emailController.text),
                      labelText: L10Helper.of(context).email,
                      hintText: L10Helper.of(context).enterYourEmail,
                    );
            },
          ),
          GetBuilder<LoginController>(
            id: 'verifyDone',
            builder: (controller) {
              return SizedBox(
                height: controller.verifyComplete ? (1).h : (3.1).h,
              );
            },
          ),
          GetBuilder<LoginController>(
            id: 'verifyDone',
            builder: (controller) {
              return Visibility(
                visible: controller.verifyComplete,
                child: Column(
                  children: [
                    SizedBox(height: 5),
                    GetBuilder<LoginController>(
                      id: 'visibility',
                      builder: (controller) {
                        return CustomTextField(
                          controller.passController,
                          hintText: L10Helper.of(context).enterYourPassword,
                          labelText: L10Helper.of(context).password,
                          isLabel: true,
                          keyName: 'text_field_log_pass',
                          isObSecure: controller.visibility,
                          validator: (val) =>
                              AppValidators.passwordValidator(controller.passController.text),
                          suffixIcon: InkWell(
                            onTap: () {
                              controller.visibility = !controller.visibility;
                              controller.update(['visibility']);
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: Image.asset(
                                (controller.visibility)
                                    ? AppAssets.visibilityOff
                                    : AppAssets.visibilityOn,
                                height: 20,
                              ),
                            ),
                          ),
                          keyboardType: TextInputType.visiblePassword,
                        );
                      },
                    ),
                    SizedBox(height: (1.8).h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          hideKeyboard(context);
                          controller.verifyMobile(context,isFromForgetPass: true);

                        },
                        child: CustomText(
                          L10Helper.of(context).forgetPass,
                          color: AppColors.blackColor,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget logoWelcomeText() {
    return Column(
      children: [
        Image.asset(AppAssets.appLogoBg, width: 30.sp, height: 30.sp),
        SizedBox(height: (4).h),
        CustomText(
          L10Helper.of(context).welcome,
          fontSize: 17.sp,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: 0.5.h),
        GetBuilder<LoginController>(
          id: 'isMobile',
          builder: (controller) {
            return CustomText(
              (!controller.isMobile)
                  ? L10Helper.of(context).enterYourEmailAndPass
                  : L10Helper.of(context).enterYourPhoneNumberAndPass,
              fontWeight: FontWeight.w400,
              fontSize: 12,
              maxLines: 2,
              textAlign: TextAlign.center,
              color: AppColors.borderColor,
            );
          }
        ),
      ],
    );
  }
}
