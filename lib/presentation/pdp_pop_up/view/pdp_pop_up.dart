import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/pdp_pop_up/controller/pdp_pop_up_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/exclusive_price_widget.dart';
import 'package:sizer/sizer.dart';

import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../clothing_size_guide/view/clothing_size_screen.dart';

class PDPPopUP {
  static PDPPopUpController controller = Get.put(PDPPopUpController());

  static openBottomSheet(BuildContext context) {
    Get.bottomSheet(
      isScrollControlled: true,
      Container(
        constraints: BoxConstraints(minHeight: 500, maxHeight: 700),
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
        decoration: const BoxDecoration(
          color: Color(0xFFFBFAF6),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            topLeft: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  L10Helper.of(context).productVariant,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackColor,
                  fontSize: 24,
                ),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Image.asset(
                    AppAssets.close1,
                    height: 20,
                    color: const Color(0xFF434343),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              constraints: BoxConstraints(maxHeight: 208, minHeight: 138),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                border: Border.all(color: AppColors.lightBorderColorColor),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFF0EFEB),
                    blurRadius: 3,
                    spreadRadius: 2,
                    offset: Offset(0, 3),
                  ),
                ],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      "assets/static/img_product_bg.png",
                      height: 86,
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              "Mango",
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            Container(
                              width: 116,
                              height: 19,
                              decoration: const BoxDecoration(
                                color: AppColors.lightRedColor,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(3),
                                  topRight: Radius.circular(3),
                                  bottomRight: Radius.circular(3),
                                  bottomLeft: Radius.circular(3),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 0,
                                vertical: 0,
                              ),
                              child: Center(
                                child: CustomText(
                                  "Buy 2 or more get 20% off",
                                  textAlign: TextAlign.center,
                                  color: context.theme.primaryColor,
                                  fontSize: 8,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        CustomText(
                          "Elegant Full Length Strapless Jumpsuit",
                          maxLines: 2,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                        const SizedBox(height: 8),
                        exclusivePrice(),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            CustomText(
                              "Rp41.000",
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                            const SizedBox(width: 4),
                            Container(
                              height: 17,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              decoration: BoxDecoration(
                                color: context.theme.primaryColor,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: CustomText(
                                "40% + 30%",
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            CustomText(
                              "Rp90.000",
                              fontWeight: FontWeight.w400,
                              textDecoration: TextDecoration.lineThrough,
                              color: Color(0xFF8B8989),
                              fontSize: 12,
                            ),

                            // const SizedBox(
                            //   width: 10,
                            // ),
                            // Container(
                            //   padding: const EdgeInsets.symmetric(
                            //       horizontal: 8, vertical: 0),
                            //   decoration: BoxDecoration(
                            //     color: AppColors.lightRedColor,
                            //     borderRadius: BorderRadius.circular(5),
                            //   ),
                            //   child: CustomText(
                            //     "40%",
                            //     fontSize: 12,
                            //     fontWeight: FontWeight.w500,
                            //     color: AppColors.themeColor,
                            //   ),
                            // )
                          ],
                        ),
                        // const SizedBox(height: 4,),
                        // CustomText(
                        //   "Rp90.000",
                        //   textDecoration: TextDecoration.lineThrough,
                        //   fontWeight: FontWeight.w400,
                        //   fontSize: 12,
                        //   color: AppColors.hintColor,
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            CustomText(
              L10Helper.of(context).chooseSize,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF555454),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 32,
              child: Center(
                child: Row(
                  children: [
                    ListView.separated(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            controller.selctedSize = controller.sizeList[index];
                            controller.update(['size']);
                          },
                          child: GetBuilder<PDPPopUpController>(
                            id: 'size',
                            builder: (controller) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                ),
                                height: 32,
                                constraints: const BoxConstraints(minWidth: 32),
                                decoration: BoxDecoration(
                                  color:
                                      (controller.selctedSize ==
                                          controller.sizeList[index])
                                      ? AppColors.transparentColor
                                      : AppColors.whiteColor,
                                  border: Border.all(
                                    color:
                                        (controller.selctedSize ==
                                            controller.sizeList[index])
                                        ? AppColors.themeColor
                                        : AppColors.lightBorderColorColor,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: CustomText(controller.sizeList[index]),
                                ),
                              );
                            },
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(width: 8);
                      },
                      itemCount: controller.sizeList.length,
                    ),
                    const SizedBox(width: 14),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const ClothingSizeScreen());
                      },
                      child: CustomText(
                        L10Helper.of(context).showChart,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        textDecoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      L10Helper.of(context).colour,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF555454),
                    ),
                    const SizedBox(height: 8),
                    GetBuilder<PDPPopUpController>(
                      id: 'color',
                      builder: (controller) {
                        return Container(
                          height: 30,
                          constraints: BoxConstraints(minWidth: 158,maxWidth: 167),
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount: controller.color.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  controller.selectedColor =
                                      controller.color[index];

                                  controller.update(['color']);
                                },
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: controller.color[index],
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color:
                                          (controller.selectedColor ==
                                              controller.color[index])
                                          ? AppColors.themeColor
                                          : AppColors.blackColor,
                                    ),
                                  ),
                                ),
                              );
                            },
                            separatorBuilder:
                                (BuildContext context, int index) {
                                  return Container(width: 8);
                                },
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "${L10Helper.of(context).quantity}:",
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF555454),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 32,
                      width: 76,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.lightBorderColorColor,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Icon(Icons.remove, size: 16),
                          const SizedBox(width: 5),
                          CustomText(
                            "1",
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                          const SizedBox(width: 5),
                          const Icon(Icons.add, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 13),
            SizedBox(height: 19),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color:AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color:context.theme.primaryColor,width: 1),
                    ),
                    child: Center(child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.bag,height: 20,color: AppColors.themeColor,),
                        SizedBox(width: 6,),
                        CustomText(L10Helper.of(context).addToCart,fontSize: 15,fontWeight: FontWeight.w400,color: AppColors.themeColor,),
                      ],
                    )),
                  )
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: CustomButton(
                    text: L10Helper.of(context).buyNow,
                    onPressed: () {},
                    keyName: 'btn_buy_now',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
