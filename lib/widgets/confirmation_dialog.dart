import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

showConfirmationDialog({
  String? title,
  String? subTitle,
  String? btn1,
  String? btn2,
  Function? onTap1,
  Function? onTap2,
}) {
  Get.dialog(
    Dialog(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment
          .start,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(title,fontWeight: FontWeight.w600,fontSize: 20,color: AppColors.blackColor,),
                  InkWell(
                    focusColor: AppColors.transparentColor,
                    highlightColor: AppColors.transparentColor,
                    splashColor: AppColors.transparentColor,
                    hoverColor: AppColors.transparentColor,
                    onTap: () {
                      Get.back();
                    },
                    child: Image.asset(
                      AppAssets.closeIcon,
                      color: AppColors.darkTextColor,
                      height: 12,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            CustomText(
              subTitle,
              fontSize: 14,
              color: Color(0xFF4B4747),
              fontWeight: FontWeight.w500,
              maxLines: 3,
            ),
            SizedBox(height: 26),
            Column(
              children: [
                CustomButton(
                  text: btn1!,
                  onPressed: () {
                    onTap1!();
                  },

                ),
                SizedBox(height: 22,),
                InkWell(
                    onTap: (){
                      onTap2!();
                    },
                    child: CustomText(btn2,fontSize: 14,fontWeight: FontWeight.w500,))
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
