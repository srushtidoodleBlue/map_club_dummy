import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:sizer/sizer.dart';

import '../utiles/colors.dart';
import 'custom_button.dart';
import 'custom_text_widget.dart';

customSuccessDialog({
  String? image,
  String? title,
  String? subTitle,
  String? btnName,
  Function? btnFunction,
  bool isBtn = true,
  double paddingTop = 55,
  double paddingBottom = 55,
}) {
  Get.dialog(
    barrierDismissible: false,

    PopScope(
      canPop: false,
      onPopInvokedWithResult: (val, data) {
        print('val...........$val');
      },
      child: Dialog(
        // insetPadding:  EdgeInsets.symmetric(horizontal: 7.w),
        child: Container(
          constraints: BoxConstraints(maxHeight: 900,minHeight:200 ),
          child: Stack(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 25),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: paddingTop ?? 55),
                    Container(
                      height: 60.sp,
                      width: 60.sp,
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.lightRRedColor2),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            image!,
                            height: 20.sp,
                            color: Get.context!.theme.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomText(
                      title!,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      color: Get.context!.theme.textTheme.labelLarge!.color,
                    ),
                    const SizedBox(height: 6),
                    CustomText(
                      subTitle,
                      color: Get.context!.theme.textTheme.bodySmall!.color,
                      fontSize: 10.sp,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      fontWeight: FontWeight.w400,
                    ),

                    (isBtn)
                        ? Padding(
                            padding: const EdgeInsets.only(top: 15),
                            child: CustomButton(
                              text: btnName!,
                              onPressed: () {
                                btnFunction!();
                              },
                            ),
                          )
                        : Container(),
                    (isBtn)
                        ? SizedBox(height: paddingBottom ?? 30)
                        : Container(height: paddingBottom ?? 55),
                  ],
                ),
              ),
              Container(
                height: 50,
                width: 50,
                child: Opacity(
                    opacity: 0.6,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5,left:6),
                      child: Image.asset(AppAssets.dialogVector,),
                    )),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
