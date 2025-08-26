import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/data_concent/controller/data_concent_controller.dart';
import 'package:map_club_new/widgets/show_toast.dart';
import 'package:sizer/sizer.dart';
import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';

class DataConsentScreen extends StatefulWidget {
  Function? function;

  DataConsentScreen({super.key, this.function});

  @override
  State<DataConsentScreen> createState() => _DataConsentScreenState();
}

class _DataConsentScreenState extends State<DataConsentScreen> {
  DataConsentController controller = Get.put(DataConsentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90), //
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
                  L10Helper.of(context).dataConsentInfo,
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
                  L10Helper.of(context).pleaseReadItCare,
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
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: SafeArea(
        bottom: true,
        child: Container(
          color: AppColors.whiteColor,
          padding: EdgeInsets.only(left: 20,right: 20,bottom: 0),
          height: 190,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12),
              CustomText(
                L10Helper.of(context).customerDataUsage,
                fontSize: (3.7).w,
                fontWeight: FontWeight.w600,
                color: AppColors.darkTextColor,
              ),
              SizedBox(height: 8),
              GestureDetector(
                onTap: () {
                  controller.isSelected = !controller.isSelected;
                  controller.update(['dataConsent']);
                },
                child: Row(
                  children: [
                    GetBuilder<DataConsentController>(
                      id: 'dataConsent',
                      builder: (controller) {
                        return Image.asset(
                          (controller.isSelected)
                              ? AppAssets.checkBox
                              : AppAssets.unCheckBox,
                          height: 18,
                          width: 18,
                        );
                      },
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: CustomText(
                        L10Helper.of(context).byCheckingTheAgreement,
                        maxLines: 4,
                        fontSize: (3.5).w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              GetBuilder<DataConsentController>(
                id: 'dataConsent',
                builder: (controller) {
                  return CustomButton(
                    color: (controller.isSelected)?AppColors.themeColor:AppColors.hintColor,
                    text: L10Helper.of(context).save,
                    onPressed: () {
                      if (controller.isSelected)
                      {
                        widget.function!();
                      }
                      else{
                      }
                    },
                  );
                }
              ),
              SizedBox(height: 15,),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "The website www.mapclub.com and/or the ",
                    children: [
                      TextSpan(
                        text: "MAPCLUB ",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "application (the ",
                        style: TextStyle(
                          fontSize: 12.sp,
                          height: 1.4,

                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "“Platform”",
                        style: TextStyle(
                          fontSize: 12.sp,
                          height: 1.4,

                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: ") are owned and operated by",
                        style: TextStyle(
                          fontSize: 12.sp,
                          height: 1.4,

                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: ") are owned and operated by ",
                        style: TextStyle(
                          fontSize: 12.sp,
                          height: 1.4,

                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "PT MAPCLUB Digital Asia (“MAPCLUB” ",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "and ",
                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "“MAPCLUB Digital Asia''",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "collectively referred to as",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "“we”",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "or",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "“us”)",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text:
                            ". The terms and conditions of use for this Platform apply to all visitors and users of the Platform",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: " (“you”)",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text:
                            ".\n\nPlease read these terms and conditions carefully, thoroughly, "
                            "and in full before using our Platform services.\n\nThe terms and conditions "
                            "set forth below constitute the terms of use for the Platform and will serve as "
                            "an agreement between you and us. By accessing and/or using the Platform, purchasing "
                            "products or services available or sold on the Platform",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: " (“Products'')",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: ", or joining as a member ",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: "(“Member”) ",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: " of the MAPCLUB Customer Loyalty Program",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text: " (“Program”)",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                      TextSpan(
                        text:
                            ", you acknowledge that you have understood, accepted, "
                            "agreed to, and are bound by all the terms and conditions "
                            "applicable to this Platform and Program, and you provide irrevocable "
                            "consent to all such terms. If you do not agree with any part or all of these terms and"
                            " conditions, you have the right not to access and/or use the Platform.",

                        style: TextStyle(
                          height: 1.4,

                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor,
                        ),
                      ),
                    ],
                    style: TextStyle(
                      fontSize: 12.sp,
                      height: 1.4,

                      fontWeight: FontWeight.w400,
                      color: AppColors.blackColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
