import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../common_controller/localization_helper.dart';
import '../utiles/assets.dart';
import '../utiles/colors.dart';
import 'custom_text_widget.dart';

Widget exclusivePrice() {
  return Container(
    height: 24,
    width: 119,
    padding: const EdgeInsets.fromLTRB(0, 2, 4, 2),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      border: Border.all(color: AppColors.notificationGreenColor),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Row(
      children: [
        Image.asset(
          AppAssets.mLogo,
          // color: AppColors.themeColor,
          width: 19,
          height: 19,
        ),
        // const SizedBox(width: 5),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 0),
            child: Container(
              height: 16,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(color: Get.context!.theme.primaryColor),
              child: Center(
                child: CustomText(
                  L10Helper.of(Get.context!).exclusivePrice.toUpperCase(),
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                  color: AppColors.whiteColor,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
