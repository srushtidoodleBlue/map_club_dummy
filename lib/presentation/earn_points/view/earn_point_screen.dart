import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/earn_points/controller/earn_points_controller.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:sizer/sizer.dart';

import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../filter_menu/controller/filter_menu_controller.dart';
import '../../filter_menu/view/filter_menu.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../../sorting_menu/view/sorting_menu_screen.dart';

class EarnPointsScreen extends StatefulWidget {
  const EarnPointsScreen({super.key});

  @override
  State<EarnPointsScreen> createState() => _EarnPointsScreenState();
}

class _EarnPointsScreenState extends State<EarnPointsScreen> {
  FilterMenuController filterMenuController = Get.put(FilterMenuController());
  EarnPointsController controller = Get.put(EarnPointsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).earnPoints),
      body: Container(
        child: GetBuilder<EarnPointsController>(
          id: 'filterMenuOpened',
          builder: (controller) {
            return Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 55,
                      decoration: const BoxDecoration(
                        color: AppColors.whiteColor,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFF3F2EE),
                            blurRadius: 2,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GetBuilder<EarnPointsController>(
                              id: 'sorting',
                              builder: (controller) {
                                return SortingMenuOption(
                                  offset: Offset(-50, 40),
                                  selectedSorting: controller.selectedSortion,

                                  onSelected: (val) {
                                    controller.selectedSortion = val;
                                    controller.update(['sorting']);
                                  },

                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CustomText(
                                        L10Helper.of(context).sort,
                                        color: const Color(0xFF434343),
                                        fontSize: 12.sp,
                                      ),
                                      const SizedBox(width: 12),
                                      Image.asset(
                                        AppAssets.sort,
                                        height: 13.sp,
                                        color: const Color(0xFF434343),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          const VerticalDivider(color: AppColors.dividerColor),
                          Expanded(
                            child: Container(
                              height: 55,
                              color: (controller.isFilterMenuOpened)
                                  ? AppColors.lightBgColor
                                  : AppColors.whiteColor,

                              child: GestureDetector(
                                onTap: () {
                                  controller.isFilterMenuOpened = true;
                                  controller.update(['filterMenuOpened']);
                                  // showAnimatedFilterMenu(context);
                                  // Get.bottomSheet(FilterMenu(), isScrollControlled: true);
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomText(
                                      L10Helper.of(context).filters,
                                      color: (controller.isFilterMenuOpened)
                                          ? AppColors.themeColor
                                          : AppColors.darkTextColor,
                                      fontSize: 12.sp,
                                    ),
                                    const SizedBox(width: 15),
                                    Image.asset(
                                      AppAssets.filter,
                                      height: 14.sp,
                                      color: (controller.isFilterMenuOpened)
                                          ? AppColors.themeColor
                                          : AppColors.darkTextColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    Expanded(
                      child: GridView.builder(
                        itemCount: controller.productList.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 370,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 15,
                        ),
                        itemBuilder: (context, index) {
                          return Container(
                            width: (Get.width - 40) / 2,
                            child: productCard(index),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                (controller.isFilterMenuOpened)
                    ? Align(
                        alignment: Alignment.bottomCenter,
                        child: FilterMenu(
                          onClose: () {
                            controller.isFilterMenuOpened = false;
                            controller.update(['filterMenuOpened']);
                          },
                        ),
                      )
                    : Container(height: 0, width: 0),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget productCard(int index) {
    print('... ${index % 2}');
    print('... index ${index}');
    return Padding(
      padding: EdgeInsets.only(
        right: (index % 2) == 1 ? 10 : 0,
        left: (index % 2) == 0 ? 10 : 0,
      ),
      child: GestureDetector(
        onTap: () {
          Get.to(() => ProductDetailScreen());
        },
        child: Container(
          width: 180,
          height: 236,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor,
                  offset: Offset(0, 3),
                  blurRadius: 3,
                  spreadRadius: 2,
                ),
              ],
              borderRadius: BorderRadius.circular(15),
              color: AppColors.whiteColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 140,
                  child: Stack(
                    children: [
                      Container(
                        height: 142,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                          color: AppColors.plpBg,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Image.asset(
                                controller.productList[index]['image'],
                                height: 100,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Container(
                          width: 126,
                          decoration: const BoxDecoration(
                            color: AppColors.lightRedColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(3.5),
                              topRight: Radius.circular(3.5),
                              bottomRight: Radius.circular(3.5),
                              bottomLeft: Radius.circular(3.5),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            //  horizontal: 10,
                            vertical: 7,
                          ),
                          child: CustomText(
                            controller.productList[index]['labelText'],
                            textAlign: TextAlign.center,
                            color: context.theme.primaryColor,
                            fontSize: 8,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 5, bottom: 18),
                          child: GestureDetector(
                            onTap: () {
                              PDPPopUP.openBottomSheet(context);
                            },
                            child: Container(
                              height: 25,
                              width: 25,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF000000).withOpacity(0.06),
                                    blurRadius: 2,
                                    spreadRadius: 2,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.add,
                                color: context.theme.primaryColor,
                                size: 21,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            controller.productList[index]['title'],
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Image.asset(AppAssets.like, height: 19),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              controller.productList[index]['subTitle'],
                              maxLines: 2,
                              fontWeight: FontWeight.w300,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Image.asset(
                            AppAssets.rate,
                            height: 14,
                            color: AppColors.ratingColor,
                          ),
                          const SizedBox(width: 5),
                          CustomText(
                            "${controller.productList[index]['rating']} | ",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            "${controller.productList[index]['sold']} items sold",
                            fontSize: 12,
                            color: AppColors.blueColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      exclusivePrice(),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          CustomText(
                            "Rp" + controller.productList[index]['price'],
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 0,
                            ),
                            decoration: BoxDecoration(
                              color: context.theme.primaryColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: CustomText(
                              "${controller.productList[index]['discount']}%",
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ],
                      ),
                      CustomText(
                        "Rp" + controller.productList[index]['price'],
                        textDecoration: TextDecoration.lineThrough,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: const Color(0xFF8B8989),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Container(
                    height: 20,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.blackColor),
                            color: controller.colors[index],
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(width: 8);
                      },
                      itemCount: controller.colors.length,
                    ),
                  ),
                ),
                SizedBox(height: 6),
                Center(
                  child: Container(
                    height: 27,

                    width: 150,
                    decoration: BoxDecoration(
                      color: Color(0xFFFDF9EB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: CustomText(
                        "500 MAPCLUB Points",
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFD2AC16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
