import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/browsw_product/controller/browse_product_controller.dart';
import 'package:map_club_new/presentation/sorting_menu/view/sorting_menu_screen.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../filter_menu/controller/filter_menu_controller.dart';
import '../../filter_menu/view/filter_menu.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';

class BrowseProductScreen extends StatefulWidget {
  final String? title;

  const BrowseProductScreen({super.key, this.title});

  @override
  State<BrowseProductScreen> createState() => _BrowseProductScreenState();
}

class _BrowseProductScreenState extends State<BrowseProductScreen> {
  FilterMenuController filterMenuController = Get.put(FilterMenuController());
  BrowseProductController controller = Get.put(BrowseProductController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 4), () {
      Get.dialog(
        Dialog(

          insetPadding: EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            constraints: BoxConstraints(maxHeight: 900,minHeight:200 ),

            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 30),
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.lightRRedColor2),
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              AppAssets.check,
                              height: 30,
                              color: Get.context!.theme.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      CustomText(
                        L10Helper.of(context).taskCompleted,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        color: Get.context!.theme.textTheme.labelLarge!.color,
                      ),
                      const SizedBox(height: 6),
                      CustomText(
                        L10Helper.of(context).asAReward,
                        color: Get.context!.theme.textTheme.bodySmall!.color,
                        fontSize: 12,
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        fontWeight: FontWeight.w400,
                      ),

                      Padding(
                        padding: const EdgeInsets.only(top: 15, bottom: 30),
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomButton(
                                fontSize: 11,

                                 fontWeight: FontWeight.w500,
                                text: L10Helper.of(context).backToTaskList,
                                onPressed: () {
                                  Get.back();
                                  Get.back();
                                },
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: CustomButton(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                text: L10Helper.of(context).cancel,
                                color: AppColors.whiteColor,
                                textColor: AppColors.themeColor,
                                isBorder: true,
                                borderColor: AppColors.themeColor,
                                onPressed: () {
                                  Get.back();
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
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
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(isCart: true, isLike: true, title: widget.title),
      body: Container(
        child: GetBuilder<BrowseProductController>(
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
                            child: GetBuilder<BrowseProductController>(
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
                          // Expanded(
                          //   child: PopupMenuButton<Map>(
                          //     itemBuilder: (context) =>
                          //     [
                          //       for (
                          //       int i = 0;
                          //       i < filterMenuController.sortingMenu.length;
                          //       i++
                          //       )
                          //         PopupMenuItem(
                          //           value: filterMenuController
                          //               .sortingMenu[i],
                          //           padding: const EdgeInsets.only(
                          //               left: 15, right: 0),
                          //           height: 30,
                          //           child: SizedBox(
                          //             width: 167,
                          //             child: Row(
                          //               mainAxisSize: MainAxisSize.min,
                          //               children: [
                          //                 (filterMenuController
                          //                     .selectedSorting ==
                          //                     filterMenuController
                          //                         .sortingMenu[i]['name'])
                          //                     ? Center(
                          //                   child: Container(
                          //                     height: 17,
                          //                     width: 2.5,
                          //                     color: AppColors.themeColor,
                          //                   ),
                          //                 )
                          //                     : Container(),
                          //                 SizedBox(width: 12),
                          //                 Image.asset(
                          //                   filterMenuController
                          //                       .sortingMenu[i]['img'],
                          //                   height: 18,
                          //                   width: 18,
                          //                 ),
                          //                 const SizedBox(width: 6),
                          //                 CustomText(
                          //                   filterMenuController
                          //                       .sortingMenu[i]['name'],
                          //                   fontSize: 15,
                          //                   fontWeight:
                          //                   ((filterMenuController
                          //                       .selectedSorting ==
                          //                       filterMenuController
                          //                           .sortingMenu[i]['name']))
                          //                       ? FontWeight.w500
                          //                       : FontWeight.w300,
                          //
                          //                   color:
                          //                   ((filterMenuController
                          //                       .selectedSorting ==
                          //                       filterMenuController
                          //                           .sortingMenu[i]['name']))
                          //                       ? AppColors.themeColor
                          //                       : AppColors.blackColor,
                          //                 ),
                          //               ],
                          //             ),
                          //           ),
                          //         ),
                          //       // PopupMenuItem 2
                          //     ],
                          //     padding: EdgeInsets.symmetric(horizontal: 15),
                          //     offset: const Offset(10, 30),
                          //     color: AppColors.whiteColor,
                          //     elevation: 2,
                          //     onSelected: (value) {
                          //       print(value);
                          //       filterMenuController.selectedSorting =
                          //       value['name'];
                          //     },
                          //     child: Row(
                          //       mainAxisAlignment: MainAxisAlignment.center,
                          //       children: [
                          //         CustomText(
                          //           L10Helper
                          //               .of(context)
                          //               .sort,
                          //           color: const Color(0xFF434343),
                          //           fontSize: 12.sp,
                          //         ),
                          //         const SizedBox(width: 12),
                          //         Image.asset(
                          //           AppAssets.sort,
                          //           height: 13.sp,
                          //           color: const Color(0xFF434343),
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // ),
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
                    SizedBox(height: 20),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Column(
                            children: [
                              Wrap(
                                children: [
                                  for (
                                    int index = 0;
                                    index < controller.productList.length;
                                    index++
                                  ) ...[
                                    Container(
                                      width: (Get.width - 30) / 2,
                                      child: GestureDetector(
                                        onTap: () {
                                          Get.to(
                                            () =>  ProductDetailScreen(),
                                          );
                                        },
                                        child: productCard(index),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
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
    print('index/........ $index ==== ${(index % 2)}');
    return Padding(
      padding: EdgeInsets.only(
        left: index % 2 == 0 ? 0 : 5,
        right: index % 2 == 0 ? 5 : 0,
        bottom: 15,
      ),
      child: GestureDetector(
        onTap: () {
          Get.to(() => ProductDetailScreen());
        },
        child: Container(
          width: 180,
          height: 330,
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
                          constraints: BoxConstraints(
                            minWidth: 118,
                            maxWidth: 126,
                          ),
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
                            fontSize: (2.1).w,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 5, bottom: 12),
                          child: GestureDetector(
                            onTap: () {
                              PDPPopUP.openBottomSheet(context);
                            },
                            child: Container(
                              height: 30,
                              width: 30,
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
                            child: Image.asset(AppAssets.like, height: 16),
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
                            height: 17,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 0,
                            ),
                            decoration: BoxDecoration(
                              color: context.theme.primaryColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Center(
                              child: CustomText(
                                "${controller.productList[index]['discount']}% + 30%",
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.whiteColor,
                              ),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
