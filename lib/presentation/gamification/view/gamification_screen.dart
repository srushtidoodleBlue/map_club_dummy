import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/daily_check_in/view/daily_check_in_screen.dart';
import 'package:map_club_new/presentation/earn_points/view/earn_point_screen.dart';
import 'package:map_club_new/presentation/gamification/controller/gammification_controller.dart';
import 'package:map_club_new/presentation/map_club_pin/view/mapclub_pin_screen.dart';
import 'package:map_club_new/presentation/redeem_points/view/redeem_points_screen.dart';
import 'package:map_club_new/presentation/transfer_points/view/transfer_points_screen.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:sizer/sizer.dart';

import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/Common_widget.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../../point_history/view/point_history_screen.dart';

class GamificationScreen extends StatefulWidget {
  const GamificationScreen({super.key});

  @override
  State<GamificationScreen> createState() => _GamificationScreenState();
}

class _GamificationScreenState extends State<GamificationScreen> {
  GamificationController controller = Get.put(GamificationController());
  late AutoScrollController scrollController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    scrollController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.horizontal,

      suggestedRowHeight: 200,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        title: L10Helper.of(context).mapClubPointsCenter,
        isCart: true,
        isScanner: true,
      ),
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          height: 215,
                          width: Get.width,
                          child: Image.asset(
                            AppAssets.enthusiastBg,
                            fit: BoxFit.fill,
                          ),
                        ),
                        Container(
                          height: 215,
                          width: Get.width,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.transparentColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 70,
                                    width: 70,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Image.asset(AppAssets.enthusiast),
                                  ),
                                  SizedBox(width: 8),
                                  CustomText(
                                    "Hi, Dewi!",
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.whiteColor,
                                  ),
                                  SizedBox(height: 8),
                                  // Container(
                                  //   padding: EdgeInsets.all(8),
                                  //   height: 67,
                                  //   width: 156,
                                  //   color: Color(0xFF101010).withOpacity(0.3),
                                  //
                                  //   child: Column(
                                  //     children: [
                                  //       Row(
                                  //         children: [
                                  //           Image.asset(
                                  //             AppAssets.pointsColor,
                                  //             height: 22,
                                  //           ),
                                  //           Row(
                                  //             children: [
                                  //               CustomText(
                                  //                 "1200 ",
                                  //                 fontSize: 20,
                                  //                 fontWeight: FontWeight.w600,
                                  //                 color: AppColors.whiteColor,
                                  //               ),
                                  //               CustomText(
                                  //                 L10Helper.of(context).points,
                                  //                 fontSize: 12,
                                  //                 fontWeight: FontWeight.w400,
                                  //                 color: AppColors.whiteColor,
                                  //               ),
                                  //               SizedBox(width: 6),
                                  //               Image.asset(
                                  //                 AppAssets.info,
                                  //                 height: 12,
                                  //               ),
                                  //             ],
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       SizedBox(height: 4),
                                  //       Row(
                                  //         mainAxisAlignment:
                                  //             MainAxisAlignment.spaceBetween,
                                  //         children: [
                                  //           CustomText(
                                  //             L10Helper.of(context).viewMyPoints,
                                  //             fontSize: 12,
                                  //             fontWeight: FontWeight.w500,
                                  //             color: AppColors.whiteColor,
                                  //           ),
                                  //           Icon(
                                  //             Icons.arrow_forward_ios_rounded,
                                  //             size: 13,
                                  //             color: AppColors.whiteColor,
                                  //           ),
                                  //         ],
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Row(
                                children: [
                                  Image.asset(
                                    AppAssets.pointsWhite,
                                    height: 28,
                                  ),
                                  SizedBox(width: 10),
                                  CustomText(
                                    "1.200 ",
                                    color: AppColors.whiteColor,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  CustomText(
                                    L10Helper.of(context).points,
                                    color: AppColors.whiteColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  SizedBox(width: 4),
                                  Image.asset(AppAssets.info, width: 12),
                                ],
                              ),
                              SizedBox(height: 16),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 8,
                                ),
                                width: Get.width,
                                height: 48,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2),
                                  color: Color(0xFF1010104).withOpacity(0.3),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          Get.to(
                                            () => MapclubPinScreen(
                                              function: (val) {
                                                Get.off(
                                                  () => RedeemPointsScreen(),
                                                );
                                              },
                                            ),
                                          );
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Image.asset(
                                              AppAssets.scanner,
                                              width: (4.8).w,
                                              // height: 21,
                                              color: AppColors.whiteColor,
                                            ),
                                            SizedBox(width: 3),
                                            CustomText(
                                              L10Helper.of(
                                                context,
                                              ).redeemPoints,
                                              fontSize: (3).w,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.whiteColor,
                                            ),
                                            Image.asset(
                                              AppAssets.arrowNext,
                                              width: 4.w,
                                              color: AppColors.whiteColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Container(
                                      height: 40,
                                      width: 2,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        color: AppColors.whiteColor.withOpacity(
                                          0.1,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          Get.to(
                                            () => MapclubPinScreen(
                                              function: (val) {
                                                Get.to(
                                                  () => TransferPointsScreen(),
                                                );
                                              },
                                            ),
                                          );
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Image.asset(
                                              AppAssets.transfer,
                                              width: (3.97).w,
                                              // height: 21,
                                              color: AppColors.whiteColor,
                                            ),
                                            SizedBox(width: 3),
                                            CustomText(
                                              L10Helper.of(
                                                context,
                                              ).transferPoints,
                                              fontSize: (3).w,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.whiteColor,
                                            ),
                                            Image.asset(
                                              AppAssets.arrowNext,
                                              width: 4.w,
                                              color: AppColors.whiteColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => PointHistoryScreen());
                      },
                      child: Container(
                        height: 49,
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.shadowColor,
                              blurRadius: 2,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              L10Helper.of(context).pointsHistory,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Image.asset(
                                AppAssets.arrowNextThin,
                                height: 15,
                                color: AppColors.blackColor,
                              ),
                            ),
                            // Icon(
                            //   Icons.arrow_forward_ios,
                            //   color: AppColors.blackColor,
                            //   size: 18,
                            // ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomText(
                      L10Helper.of(context).currentMission,
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: 4),
                    SizedBox(
                      height: 123,
                      child: ListView.separated(
                        controller: scrollController,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return AutoScrollTag(
                            key: ValueKey(index),
                            controller: scrollController!,
                            index: index,
                            child: GestureDetector(
                              onTap: () {
                                if (controller.missions[index]['title'] ==
                                    "Daily check-in") {
                                  Get.to(() => DailyCheckInScreen());
                                }
                                scrollController.scrollToIndex(
                                  index,
                                  preferPosition: AutoScrollPosition.middle,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.all(12),
                                height: 123,
                                width: 143,
                                decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.lightBorderColorColor,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 22,
                                      width: 90,
                                      decoration: BoxDecoration(
                                        color: AppColors.lightBgColor,

                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: Center(
                                        child: CustomText(
                                          fontSize: 10,
                                          color: AppColors.themeColor,
                                          fontWeight: FontWeight.w600,
                                          "${L10Helper.of(context).get}"
                                          " ${controller.missions[index]['points']} ${L10Helper.of(context).points}",
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    SizedBox(
                                      height: 40,
                                      child: CustomText(
                                        controller.missions[index]['title'],
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xFF1D2939),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Row(
                                      children: [
                                        SizedBox(
                                          height: 6,
                                          width: 81,
                                          child: LinearProgressIndicator(
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                            backgroundColor:
                                                AppColors.lightBorderColorColor,

                                            color: Color(0xFFFACC15),
                                            value:
                                                controller
                                                    .missions[index]['complete'] /
                                                controller
                                                    .missions[index]['total'],
                                          ),
                                        ),
                                        SizedBox(width: 7),
                                        CustomText(
                                          "${controller.missions[index]['complete']} of ${controller.missions[index]['total']}",
                                          fontSize: 10,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(width: 8);
                        },
                        itemCount: controller.missions.length,
                      ),
                    ),
                    SizedBox(height: 20),
                    titleAndViewAll(
                      title: L10Helper.of(context).earnMore,
                      function: () {
                        Get.to(() => EarnPointsScreen());
                      },
                      isSubTitle: false,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // const SizedBox(height: 5),
                  SizedBox(
                    height: 378,
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return SizedBox(width: 15);
                      },
                      shrinkWrap: true,
                      itemCount: 5,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return productCard(index, 5);
                      },
                    ),
                  ),
                  SizedBox(height: 10),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: CustomText(
                            L10Helper.of(context).boostYourPoints,
                            color: AppColors.blackColor,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 4),
                        Stack(
                          children: [
                            Container(
                              height: 180,
                              width: Get.width,
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(
                                      AppAssets.boostPintBg,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Container(
                                    height: 180,
                                    width: Get.width,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 0,
                                      vertical: 20,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.transparentColor,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          AppAssets.boostPintBg,
                                        ),
                                        fit: BoxFit.fill,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        SizedBox(width: 15),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 160,
                                              child: CustomText(
                                                L10Helper.of(
                                                  context,
                                                ).completeTaskToGetMore,
                                                fontSize: (4.9).w,
                                                maxLines: 3,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.whiteColor,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            CustomButton(
                                              color: AppColors.whiteColor,
                                              textColor: AppColors.themeColor,
                                              text: L10Helper.of(
                                                context,
                                              ).viewMore,
                                              onPressed: () {},
                                              height: 40,
                                              width: 120,
                                            ),
                                          ],
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: ListView.separated(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: 3,
                                            itemBuilder: (context, index) {
                                              return Container(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 15,
                                                  horizontal: 10,
                                                ),
                                                width: 126,
                                                decoration: BoxDecoration(
                                                  color: AppColors.whiteColor,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Column(
                                                  children: [
                                                    CustomText(
                                                      "+ 200 Points",
                                                      color:
                                                          AppColors.themeColor,
                                                      fontSize: 8,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                    SizedBox(height: 13),
                                                    CustomText(
                                                      "Browse Latest\nBX2 Collection",
                                                      fontSize: 14,
                                                      color:
                                                          AppColors.blackColor,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                    SizedBox(height: 8),
                                                    CustomButton(
                                                      text: L10Helper.of(
                                                        context,
                                                      ).checkNow,
                                                      onPressed: () {},
                                                      isBorder: true,
                                                      color:
                                                          AppColors.whiteColor,
                                                      textColor:
                                                          AppColors.themeColor,
                                                      borderColor:
                                                          AppColors.themeColor,
                                                      height: 38,
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                            separatorBuilder:
                                                (
                                                  BuildContext context,
                                                  int index,
                                                ) {
                                                  return SizedBox(width: 4);
                                                },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget productCard(int index, int length) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 10,
        top: 5,
        left: index == 0 ? 15 : 0,
        right: length - index == 0 ? 15 : 0,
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
