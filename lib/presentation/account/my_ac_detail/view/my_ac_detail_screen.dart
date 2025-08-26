import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/controller/my_ac_controller.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/view/otp_verification_screen.dart';
import 'package:map_club_new/presentation/change_email/change_email_screen.dart';
import 'package:map_club_new/presentation/change_mobile/view/chnage_mobile_screen.dart';

import 'package:sizer/sizer.dart';

import '../../../../common_controller/localization_helper.dart';
import '../../../../utiles/assets.dart';
import '../../../../utiles/colors.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_text_widget.dart';
import 'edit_ac_detail_acreen.dart';

class MyAcDetailScreen extends StatefulWidget {
  const MyAcDetailScreen({super.key});

  @override
  State<MyAcDetailScreen> createState() => _MyAcDetailScreenState();
}

class _MyAcDetailScreenState extends State<MyAcDetailScreen> {
  MyAccountController controller = Get.put(MyAccountController());

  @override
  void initState() {
    controller.getProfileData(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyAccountController>(
      id: 'profile',
      builder: (controller) {
        return Scaffold(
          appBar: BackArrowAppBar(
            title: L10Helper.of(context).myAcDetail,
            isLike: true,
            isCart: true,
          ),
          body: controller.isLoading
              ? Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        GetBuilder<MyAccountController>(
                          id: 'edit',
                          builder: (controller) {
                            final profileData =
                                controller.dataModel?.data.first;
                            return (controller.isEdit)
                                ? profileData == null
                                      ? Text("No Data Found")
                                      : EditAcDetailScreen(
                                          profileData: profileData!,
                                        )
                                : Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 32,
                                      horizontal: 3.w,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: AppColors.whiteColor,
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            CustomText(
                                              L10Helper.of(
                                                context,
                                              ).personalInfo,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF3D3D3D),
                                              fontSize: 20,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                controller.isEdit = true;
                                                controller.update(['edit']);
                                              },
                                              child: Image.asset(
                                                AppAssets.edit,
                                                height: 18,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 16),
                                        datVal(
                                          title: L10Helper.of(
                                            context,
                                          ).firstName,
                                          val: profileData?.firstName ?? '',
                                        ),
                                        SizedBox(height: 12),
                                        datVal(
                                          title: L10Helper.of(context).lastName,
                                          val: profileData?.lastName,
                                        ),
                                        SizedBox(height: 12),
                                        datVal(
                                          title: L10Helper.of(context).dob,
                                          val: profileData?.birthDate,
                                        ),
                                        SizedBox(height: 12),
                                        datVal(
                                          title: L10Helper.of(context).gender,
                                          val: profileData?.gender,
                                        ),
                                        SizedBox(height: 12),
                                        datVal(
                                          title: L10Helper.of(
                                            context,
                                          ).enrolmentLocation,
                                          val: profileData?.enrollmentLocation,
                                          height: 36,
                                        ),
                                        SizedBox(height: 12),
                                        datVal(
                                          title: L10Helper.of(
                                            context,
                                          ).enrolmentDate,
                                          val: controller.formatEnrollmentDate(
                                            profileData?.enrollmentDate ?? '',
                                          ),
                                          height: 36,
                                        ),
                                        SizedBox(height: 12),
                                        datVal(
                                          title: L10Helper.of(context).referral,
                                          val: profileData?.referralCode ?? '',
                                        ),
                                        SizedBox(height: 12),
                                        datVal(
                                          title: L10Helper.of(
                                            context,
                                          ).domicileCity,
                                          val: profileData?.address ?? '',
                                          height: 36,
                                        ),
                                      ],
                                    ),
                                  );
                          },
                        ),
                        SizedBox(height: 16),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 32,
                            horizontal: 3.w,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColors.whiteColor,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                L10Helper.of(context).acInfo,
                                fontSize: 20,
                                color: Color(0xFF3D3D3D),
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: 16),
                              editTile(
                                L10Helper.of(context).emailAddress,
                                controller.dataModel?.data.first.email ?? '',
                                () {
                                  Get.to(
                                    () => OtpVerificationScreen(
                                      resendOtp: () {},
                                      otpVerification: (val) {
                                        Get.off(() => ChangeEmailScreen());
                                      },
                                      isEmail: true,
                                    ),
                                  );
                                },
                              ),
                              SizedBox(height: 20),
                              editTile(
                                L10Helper.of(context).mobileNumber,
                                controller.dataModel?.data.first.mobile ?? '',
                                () {
                                  Get.to(
                                    () => OtpVerificationScreen(
                                      resendOtp: () {},
                                      otpVerification: (val) {
                                        Get.off(() => ChangeMobileScreen());
                                      },
                                    ),
                                  );
                                },
                              ),
                              SizedBox(height: 20),
                              editTile(
                                L10Helper.of(context).mapCluPin,
                                "***********",
                                () {},
                              ),
                              SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget datVal({String? title, String? val, double? height}) {
    return Container(
      constraints: BoxConstraints(maxHeight: 49, minHeight: 32),
      //color: Colors.yellow,
      child: Row(
        children: [
          Container(
            // color: AppColors.themeColor,
            width: 27.w,
            child: CustomText(
              title!.toUpperCase(),
              fontWeight: FontWeight.w400,
              fontSize: (4).w,
              color: AppColors.darkTextColor,
            ),
          ),
          SizedBox(width: 16),
          CustomText(
            val,
            fontWeight: FontWeight.w400,
            color: AppColors.textColor,
            fontSize: (4.34).w,
          ),
        ],
      ),
    );
  }

  Widget editTile(String title, String val, Function function) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          hoverColor: AppColors.transparentColor,
          splashColor: AppColors.transparentColor,
          focusColor: AppColors.transparentColor,
          highlightColor: AppColors.transparentColor,
          onTap: () {
            function();
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                title,
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: AppColors.darkTextColor,
              ),
              Image.asset(
                AppAssets.edit,
                height: 18,
                color: AppColors.blackColor,
              ),
            ],
          ),
        ),
        SizedBox(height: 14),
        CustomText(val, fontSize: 16, maxLines: 3, color: Color(0xFF666666)),
      ],
    );
  }
}
