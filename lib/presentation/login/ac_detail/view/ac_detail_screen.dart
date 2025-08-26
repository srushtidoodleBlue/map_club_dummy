import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:map_club_new/presentation/data_concent/view/data_concent_screen.dart';
import 'package:map_club_new/widgets/common_webview.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:map_club_new/widgets/show_toast.dart';
import 'package:sizer/sizer.dart';
import '../../../../common_controller/localization_helper.dart';
import '../../../../utiles/assets.dart';
import '../../../../utiles/colors.dart';
import '../../../../utiles/validator.dart';
import '../../../../widgets/common_drop_down.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_text_field.dart';
import '../../../../widgets/custom_text_widget.dart';
import '../controller/ac_detail_controller.dart';

class AccountDetailInfoScreen extends StatefulWidget {
  String? mobileNo;
  String? prefix;
  String? mobileVerificationToken;

  AccountDetailInfoScreen({
    super.key,
    this.prefix,
    this.mobileNo,
    this.mobileVerificationToken,
  });

  @override
  State<AccountDetailInfoScreen> createState() =>
      _AccountDetailInfoScreenState();
}

class _AccountDetailInfoScreenState extends State<AccountDetailInfoScreen> {
  AcDetailController controller = Get.put(AcDetailController());
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.phoneNumber = widget.mobileNo!;
    controller.prefix = widget.prefix!;
    controller.mobileVerificationToken = widget.mobileVerificationToken!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        height: 108,
        child: Column(
          children: [
            InkWell(
              splashColor: AppColors.transparentColor,
              highlightColor: AppColors.transparentColor,
              focusColor: AppColors.transparentColor,
              hoverColor: AppColors.transparentColor,
              onTap: () {
                if (controller.privacyPolicy) {
                  controller.privacyPolicy = !controller.privacyPolicy;
                  controller.update(['privacyPolicy']);
                } else {
                  Get.to(
                    () => DataConsentScreen(
                      function: () {
                        hideKeyboard(context);
                        controller.privacyPolicy = !controller.privacyPolicy;
                        controller.update(['privacyPolicy']);
                        Get.back();
                      },
                    ),
                  );
                }
              },
              child: Row(
                children: [
                  GetBuilder<AcDetailController>(
                    id: 'privacyPolicy',
                    builder: (controller) {
                      return Image.asset(
                        (controller.privacyPolicy)
                            ? AppAssets.checkBox
                            : AppAssets.unCheckBox,
                        height: 18,
                        width: 18,
                      );
                    },
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: L10Helper.of(context).pleaseAccept + " ",
                        style: TextStyle(
                          color: AppColors.darkTextColor,
                          fontSize: (3.6).w,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(
                            text: L10Helper.of(context).termsAndCondition,
                            style: TextStyle(
                              color: AppColors.darkTextColor,
                              fontSize: (3.6).w,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.underline,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.to(
                                  () => CommonWebview(
                                    title: L10Helper.of(
                                      context,
                                    ).termsAndCondition,
                                    url:
                                        "http://doodlebluelive.com:2063/terms-and-conditions",
                                  ),
                                );
                              },
                          ),
                          TextSpan(
                            text: " ${L10Helper.of(context).and} ",
                            style: TextStyle(
                              color: AppColors.darkTextColor,
                              fontSize: (3.6).w,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: L10Helper.of(context).privacyPolicy,
                            style: TextStyle(
                              color: AppColors.darkTextColor,
                              fontSize: (3.6).w,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          TextSpan(
                            text: ".",
                            style: TextStyle(
                              color: AppColors.darkTextColor,
                              fontSize: (3.6).w,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      maxLines: 3,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            GetBuilder<AcDetailController>(
              id: 'privacyPolicy',
              builder: (controller) {
                return CustomButton(
                  color: controller.privacyPolicy
                      ? AppColors.themeColor
                      : AppColors.hintColor,
                  text: L10Helper.of(context).signUp,
                  onPressed: () {
                    hideKeyboard(context);
                    if (controller.privacyPolicy) {
                      if (formKey.currentState!.validate()) {
                        if (!controller.isEmailVerified) {
                          showToast(
                            1,
                            msg: L10Helper.of(context).pleaseVerifyEmail,
                            context: context
                          );
                        } else {
                          controller.register(context);
                        }
                      }
                    }
                    // Get.to(() => DataConsentScreen());
                  },
                );
              },
            ),
          ],
        ),
      ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(65), //
        child: AppBar(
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
                  L10Helper.of(context).accountDetails,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          titleSpacing: 5,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(00), // 👈 bottom height
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 47, bottom: 10, right: 15),
                child: CustomText(
                  L10Helper.of(context).inputYourData,
                  fontSize: 11.sp,
                  color: AppColors.borderColor,
                  fontWeight: FontWeight.w300,
                  maxLines: 3,
                ),
              ),
            ),
          ),
        ),
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    L10Helper.of(context).accountDetails,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 8),
                  CustomTextField(
                    controller.emailController,
                    hintText: L10Helper.of(context).enterYourEmail,
                    isLabel: true,
                    onChanged: (val){
                      if(controller.verifiedEmail.isNotEmpty){
                        if(controller.verifiedEmail!=val)
                        {
                          controller.isEmailVerified=false;
                          controller.update(['emailVerified']);
                        }
                        else{
                          controller.isEmailVerified=true;
                          controller.update(['emailVerified']);

                        }
                      }
                    },
                    keyboardType: TextInputType.emailAddress,
                    keyName: "txt_email",
                    validator: (val) => AppValidators.emailValidator(
                      controller.emailController.text,
                    ),
                    labelText: L10Helper.of(context).email,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        hoverColor: AppColors.transparentColor,
                        focusColor: AppColors.transparentColor,
                        splashColor: AppColors.transparentColor,
                        highlightColor: AppColors.transparentColor,
                        onTap: () async {
                          hideKeyboard(context);
                          String? verification = AppValidators.emailValidator(
                            controller.emailController.text,
                          );
                          if (verification == null) {
                            if(!controller.isEmailVerified){
                              controller.verifyEmail(context);

                            }
                          } else {
                            showToast(1, msg: verification,context:
                            context);
                          }
                        },
                        child: GetBuilder<AcDetailController>(
                          id: 'emailVerified',
                          builder: (controller) {
                            return CustomText(
                              (controller.isEmailVerified)
                                  ? L10Helper.of(context).verified
                                  : L10Helper.of(context).verify,
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                              textDecoration: TextDecoration.underline,
                              color: (controller.isEmailVerified)
                                  ? AppColors.themeColor
                                  : AppColors.textColor,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      controller.offerMApClub = !controller.offerMApClub;
                      controller.update(['offerMapClub']);
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: GetBuilder<AcDetailController>(
                            id: 'offerMapClub',
                            builder: (controller) {
                              return Image.asset(
                                (controller.offerMApClub)
                                    ? AppAssets.checkBox
                                    : AppAssets.unCheckBox,
                                height: 16,
                                width: 16,
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: CustomText(
                            L10Helper.of(context).iWouldLikeToGet,
                            color: AppColors.darkTextColor,
                            fontSize: 14,
                            maxLines: 2,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(height: 8),
                  GetBuilder<AcDetailController>(
                    id: 'visibility',
                    builder: (controller) {
                      return CustomTextField(
                        controller.passController,
                        hintText: L10Helper.of(context).enterYourPassword,
                        labelText: L10Helper.of(context).password,
                        isLabel: true,
                        keyName: 'txt_password',
                        isObSecure: controller.visibility,
                        validator: (val) =>
                            AppValidators.passwordValidator(val),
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
                  SizedBox(height: 8),
                  GetBuilder<AcDetailController>(
                    id: 'visibility',
                    builder: (controller) {
                      return CustomTextField(
                        controller.confPassController,
                        hintText: L10Helper.of(context).confirmPass,
                        keyName: 'txt_password',
                        isObSecure: controller.visibilityConf,
                        validator: (val) =>
                            AppValidators.confirmPasswordValidator(
                              controller.confPassController.text,
                              controller.passController.text,
                            ),
                        suffixIcon: InkWell(
                          onTap: () {
                            controller.visibilityConf =
                                !controller.visibilityConf;
                            controller.update(['visibility']);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: GetBuilder<AcDetailController>(
                              id: 'visibility',
                              builder: (controller) {
                                return Image.asset(
                                  (controller.visibilityConf)
                                      ? AppAssets.visibilityOff
                                      : AppAssets.visibilityOn,
                                  height: 20,
                                );
                              },
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.visiblePassword,
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  CustomText(
                    L10Helper.of(context).personalDetails,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 8),
                  CustomTextField(
                    controller.fNameController,
                    hintText: L10Helper.of(context).firstName,
                    isLabel: true,
                    keyboardType: TextInputType.text,
                    validator: (val) => AppValidators.emptyValidation(
                      controller.fNameController.text,
                      L10Helper.of(context).firstName,
                    ),
                    isNameOnly: true,

                    keyName: "txt_fname",
                    labelText: L10Helper.of(context).name,
                  ),
                  SizedBox(height: 8),
                  CustomTextField(
                    controller.lNameController,
                    keyboardType: TextInputType.text,
                    isNameOnly: true,
                    hintText: L10Helper.of(context).lastName,
                    keyName: "txt_lname",
                    validator: (val) => AppValidators.emptyValidation(
                      controller.lNameController.text,
                      L10Helper.of(context).lastName,
                    ),
                  ),
                  SizedBox(height: 8),
                  CustomTextField(
                    controller.dobController,
                    hintText: '00/00/0000',
                    validator: (val) => AppValidators.ageValidator(
                      controller.dobController.text,
                    ),

                    isLabel: true,
                    labelText: L10Helper.of(context).dateOfBirt,
                    keyName: "txt_dob",
                    readOnly: true,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Image.asset(AppAssets.calender, height: 24),
                    ),
                    onTap: () async {
                      DateTime? date = await controller.selectDate(context);
                      DateFormat dateFormat = DateFormat('dd/MM/yyyy');
                      if (date != null) {
                        print('date formate...... ${dateFormat.format(date)}');
                        controller.dobController.text = dateFormat.format(date);
                      }
                    },
                  ),
                  SizedBox(height: 8),
                  GetBuilder<AcDetailController>(
                    id: 'gender',

                    builder: (controller) {
                      // // Normalize gender list to have "value" key for display
                      // final formattedGenderList = controller.genderList
                      //     .map(
                      //       (e) => {
                      //         ...e,
                      //         "value": e["name"] ?? e["label"] ?? e["value"],
                      //       },
                      //     )
                      //     .toList();
                      //
                      // // Find the selected value from formatted list by ID match
                      // final selected = formattedGenderList.firstWhere(
                      //   (item) =>
                      //       item["id"] == controller.selectedGender?["id"],
                      //   orElse: () => {},
                      // );
                      return CustomDropdown(
                        value: controller.selectedGender == null
                            ? null
                            : controller.selectedGender,
                        hint: L10Helper.of(context).gender,
                        items: controller.genderList,
                        isLabel: true,
                        validator: (val) {
                          if (val == null) {
                            return L10Helper.of(context).genderRequired;
                          }
                          return null;
                        },

                        labelText: L10Helper.of(context).gender,
                        onChanged: (val) {
                          controller.selectedGender = val;
                          print('val........$val');
                          //  controller.update(['gender']);
                        },
                      );
                    },
                  ),
                  SizedBox(height: 8),
                  CustomTextField(
                    controller.referral,
                    hintText: L10Helper.of(context).enterCode,
                    isLabel: true,
                    labelText: L10Helper.of(context).referralCode,
                    keyName: "txt_referral",
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        highlightColor: AppColors.transparentColor,
                        splashColor: AppColors.transparentColor,
                        focusColor: AppColors.transparentColor,
                        hoverColor: AppColors.transparentColor,
                        onTap: () {
                          hideKeyboard(context);
                          if(controller.referral.text.isNotEmpty)
                          {
                            controller.applyReferralCode(context);
                          }

                          else{
                            showToast(1,msg: L10Helper.of(context).pleaseEnterReferralCode,context: context);
                          }
                        },
                        child: GetBuilder<AcDetailController>(
                          id: 'referral',
                          builder: (controller) {
                            return CustomText(
                              L10Helper.of(context).apply,
                              fontSize: 14,
                              textDecoration: TextDecoration.underline,
                              color: (controller.isReferralApply)
                                  ? AppColors.themeColor
                                  : AppColors.textColor,
                              fontWeight: FontWeight.w500,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
