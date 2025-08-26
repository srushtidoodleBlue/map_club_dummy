import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:sizer/sizer.dart';

import '../common_controller/localization_helper.dart';
import 'custom_text_widget.dart';

Widget backArrowAuth() {
  return Align(
    alignment: Alignment.topLeft,
    child: GestureDetector(
      onTap: () {
        Get.back();
      },
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.whiteColor,
          border: Border.all(color: Get.context!.theme.primaryColor),
        ),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Image.asset(
            AppAssets.arrowBack,
            color: Get.context!.theme.primaryColor,
          ),
        ),
      ),
    ),
  );
}

Widget bottomTriangle() {
  return Align(
    alignment: Alignment.bottomLeft,
    child: Image.asset(AppAssets.bottomCorner,height: 14.h,),
  );

}

Widget topTriangle() {
  return Align(
    alignment: Alignment.topRight,
    child: Image.asset(AppAssets.topCorner,height: 14.h,),
  );
}

Widget titleAndViewAll({
  String? title,
  Function? function,
  bool? isSubTitle = true,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            title,
            fontWeight: FontWeight.w500,
            color: AppColors.blackColor,
            fontSize: 17,
          ),
          (isSubTitle!)
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: CustomText(
                    L10Helper.of(Get.context!).doNotMissCurrentOffer,
                    fontSize: (8.5).sp,
                    color: const Color(0xFF4A4B4B),
                  ),
                )
              : Container(),
        ],
      ),
      GestureDetector(
        onTap: () {
          hideKeyboard(Get.context!);
          function!();
        },
        child: CustomText(
          L10Helper.of(Get.context!).viewAll,
          fontWeight: FontWeight.w500,
          color: Get.context!.theme.primaryColor,
          fontSize: 12,
          textDecoration: TextDecoration.underline,
        ),
      ),
    ],
  );
}

Widget categoryCard({
  String? img,
  String? name,
  Function? function,
  double? width,
}) {
  return Container(
    height: (width ?? ((Get.width - 50) / 3)) - 20,
    width: width ?? (Get.width - 50) / 3,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
    child: Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),

          child: Image.asset(
            img!,
            height: (width ?? ((Get.width - 40) / 3)) - 20,
            width: width ?? (Get.width - 40) / 3,
            fit: BoxFit.cover,
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: CustomText(
              name,
              color: AppColors.whiteColor,
              fontSize: (10.5).sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget categoryCard2({String? img, String? name, Function? function}) {
  return GestureDetector(
    onTap: () {
      function!();
    },
    child: Container(
      height: (((Get.width - 20) / 2) - 30),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              img!,
              fit: BoxFit.cover,
              height: ((Get.width - 20) / 2),
              width: Get.width,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 30,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  Color(0xFF000000).withOpacity(0.5),
                  Color(0xFF666666).withOpacity(0.5),
                ]),
                // color: const Color(0xFF666666).withAlpha(90),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              child: Center(
                child: CustomText(
                  name,
                  color: AppColors.whiteColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
