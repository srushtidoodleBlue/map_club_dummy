import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_button.dart';

import '../common_controller/localization_helper.dart';
import 'custom_text_widget.dart';

mobileISNotRegistered(Function onRegister) {
  Get.bottomSheet(
    Container(
      height: 250,
      width: Get.width,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Align(
                alignment: Alignment.topRight,
                child: Image.asset(
                  AppAssets.close1,
                  height: 25,
                ),
              )),
          SizedBox(
            height: 22,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: CustomText(
              L10Helper.of(Get.context!).thisMobileNo,
              fontSize: 18,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.w500,
              maxLines: 2,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          CustomText(
            L10Helper.of(Get.context!).doYouWantTo,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.borderColor,
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                    color: AppColors.whiteColor,
                    borderColor: AppColors.themeColor,
                    textColor: AppColors.themeColor,
                    isBorder: true,
                    text: L10Helper.of(Get.context!).yes,
                    onPressed: () {
                      Get.back();
                      onRegister();
                    }),
              ),
              SizedBox(
                width: 20,
              ),
              Expanded(
                child: CustomButton(
                    color: AppColors.themeColor,
                    text: L10Helper.of(Get.context!).no,
                    onPressed: () {
                      Get.back();
                    }),
              ),
            ],
          )
        ],
      ),
    ),
  );
}
