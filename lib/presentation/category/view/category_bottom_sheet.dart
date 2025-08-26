import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/widgets/common_cached_network.dart';
import 'package:sizer/sizer.dart';

import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/common_shimmer_widget.dart';
import '../../../widgets/custom_text_widget.dart';
import '../controller/category_controller.dart';
import 'category_screen.dart';

Widget categoryBottomSheet(BuildContext context) {
  CategoryController controller = Get.put(CategoryController());
  return GetBuilder<CategoryController>(
    id: "isLoading",
    builder: (controller) {
      return Container(
        constraints: BoxConstraints(maxHeight: 500, minHeight: 300),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                height: 42,
                width: 42,
                decoration: const BoxDecoration(
                  color: AppColors.whiteColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textColor,
                      offset: Offset(0, 3),
                      blurRadius: 3,
                    ),
                  ],
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Image.asset(AppAssets.closeIcon, height: 20),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            (controller.isDataLoad)
                ? Expanded(
                    child: Container(
                      width: Get.width,
                      color: AppColors.whiteColor,
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              for (int i = 0; i < 30; i++)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  child: SizedBox(
                                    width: (Get.width - 100) / 4,
                                    child: CommonShimmerWidget(
                                      width: (Get.width - 100) / 4,

                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: (1).w,
                                            ),
                                            child: Container(
                                              height: 7.h,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: AppColors.lightGrey,
                                                border: Border.all(
                                                  color:
                                                      AppColors.lightRedColor,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Center(
                                            child: Container(
                                              // color: AppColors.hintColor,
                                              height: 40,
                                              child: CustomText(
                                                "",
                                                textAlign: TextAlign.center,
                                                fontSize: 10.sp,
                                                color: Get
                                                    .context!
                                                    .theme
                                                    .textTheme
                                                    .labelLarge!
                                                    .color,
                                                maxLines: 2,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    width: Get.width,
                    decoration: const BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: ListView(
                      physics: ClampingScrollPhysics(),
                      shrinkWrap: true,
                      children: [
                        const SizedBox(height: 15),
                        Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            for (
                              int i = 0;
                              i < controller.categoryData.length;
                              i++
                            ) ...[
                              (controller.categoryData[i].children.isNotEmpty)?Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                child: SizedBox(
                                  width: (Get.width - 100) / 4,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: (1).w,
                                        ),
                                        child: InkWell(
                                          hoverColor: AppColors.transparentColor,
                                          focusColor: AppColors.transparentColor,
                                          splashColor: AppColors.transparentColor,
                                          highlightColor: AppColors.transparentColor,
                                          onTap: () {
                                              print('tappped..........');
                                              Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoryScreen(data: controller.categoryData[i])));

                                          },
                                          child: Container(
                                            height: 7.h,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: AppColors.lightRedColor,
                                              ),
                                            ),
                                            child: Center(
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  15,
                                                ),
                                                child: CustomCachedNetwork(
                                                  imageUrl:
                                                      controller
                                                          .categoryData[i]
                                                          .image ??
                                                      '',
                                                  key: ValueKey(
                                                    controller
                                                            .categoryData[i]
                                                            .image ??
                                                        '',
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Center(
                                        child: Container(
                                          // color: AppColors.hintColor,
                                          height: 40,
                                          child: CustomText(
                                            "${controller.categoryData[i].name}",
                                            textAlign: TextAlign.center,
                                            fontSize: 10.sp,
                                            color: Get
                                                .context!
                                                .theme
                                                .textTheme
                                                .labelLarge!
                                                .color,
                                            maxLines: 2,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ):Container(),
                            ],
                          ],
                        ),
                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
          ],
        ),
      );
    },
  );
}
