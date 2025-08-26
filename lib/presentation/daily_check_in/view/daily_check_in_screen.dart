import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/coupons/view/coupon_screen.dart';
import 'package:map_club_new/presentation/daily_check_in/controller/daily_check_in_controller.dart';
import 'package:map_club_new/presentation/map_club_point_task/view/map_club_point_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

class DailyCheckInScreen extends StatefulWidget {
  const DailyCheckInScreen({super.key});

  @override
  State<DailyCheckInScreen> createState() => _DailyCheckInScreenState();
}

class _DailyCheckInScreenState extends State<DailyCheckInScreen> {
  late AutoScrollController autoScrollController;
  DailyCheckInController controller = Get.put(DailyCheckInController());
  Duration remaining = const Duration(hours: 10, minutes: 45, seconds: 22);
  Timer? timer;

  void startCountdown() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remaining.inSeconds > 0) {
        setState(() {
          remaining = remaining - const Duration(seconds: 1);
        });
      } else {
        timer.cancel();
      }
    });
  }

  String formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(duration.inHours)}:"
        "${twoDigits(duration.inMinutes.remainder(60))}:"
        "${twoDigits(duration.inSeconds.remainder(60))}";
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startCountdown();

    autoScrollController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.horizontal,

      suggestedRowHeight: 200,
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: "Daily Check In"),
      body: Container(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    width: Get.width,
                    height: 218,
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(11),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadowColor,
                          offset: Offset(0, 0),
                          blurRadius: 3,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          "Daily check-in Progress",
                          fontSize: 16,
                          color: AppColors.textColor,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: 4),
                        CustomText(
                          L10Helper.of(context).youWillGetExtraPoints,
                          fontSize: 12,
                          maxLines: 2,
                          color: AppColors.textColor,
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(height: 20),
                        Container(
                          height: 56,
                          child: ListView.separated(
                            controller: autoScrollController,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return AutoScrollTag(
                                key: ValueKey(index),
                                controller: autoScrollController,
                                index: index,
                                child: dailyCheckInDay(index),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(width: 4);
                            },
                            itemCount: controller.dailyCheckIn.length,
                          ),
                        ),
                        SizedBox(height: 20),
                        CustomButton(
                          text: "Check-in Now",
                          onPressed: () {},
                          color: AppColors.whiteColor,
                          isBorder: true,
                          borderColor: AppColors.themeColor,
                          height: 32,
                          textColor: AppColors.themeColor,
                          fontSize: 12,
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(height: 17),
                  // CustomText(
                  //   L10Helper.of(context).anotherWaytoGetThis,
                  //   fontSize: 16,
                  //   fontWeight: FontWeight.w500,
                  // ),

                  // SizedBox(height: 12),
                  // Expanded(
                  //   child: GridView.builder(
                  //     itemCount: 4,
                  //     physics: ClampingScrollPhysics(),
                  //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //       crossAxisCount: 2,
                  //       mainAxisExtent: 145,
                  //       mainAxisSpacing: 12,
                  //       crossAxisSpacing: 20,
                  //     ),
                  //     itemBuilder: (context, index) {
                  //       return Container(
                  //         padding: EdgeInsets.symmetric(
                  //           vertical: 13,
                  //           horizontal: 10,
                  //         ),
                  //         width: 126,
                  //         decoration: BoxDecoration(
                  //           color: AppColors.whiteColor,
                  //           borderRadius: BorderRadius.circular(12),
                  //           border: Border.all(
                  //             color: AppColors.lightBorderColorColor,
                  //             width: 0.5,
                  //           ),
                  //         ),
                  //         child: Column(
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           children: [
                  //             Container(
                  //               decoration: BoxDecoration(
                  //                 color: Color(0xFFFCF9F9),
                  //                 borderRadius: BorderRadius.circular(24),
                  //               ),
                  //               child: Center(
                  //                 child: CustomText(
                  //                   "+ 200 Points",
                  //                   color: AppColors.themeColor,
                  //                   fontSize: 10,
                  //                   fontWeight: FontWeight.w500,
                  //                 ),
                  //               ),
                  //               height: 22,
                  //               width: 77,
                  //             ),
                  //             SizedBox(height: 8),
                  //             CustomText(
                  //               "Browse Latest\nBX2 Collection",
                  //               fontSize: 14,
                  //               color: AppColors.blackColor,
                  //               fontWeight: FontWeight.w600,
                  //             ),
                  //             SizedBox(height: 12),
                  //             CustomButton(
                  //               text: L10Helper.of(context).checkNow,
                  //               onPressed: () {
                  //                 Get.to(() => MapClubPointScreen());
                  //               },
                  //               isBorder: true,
                  //               color: AppColors.whiteColor,
                  //               textColor: AppColors.themeColor,
                  //               borderColor: AppColors.themeColor,
                  //               height: 36,
                  //             ),
                  //           ],
                  //         ),
                  //       );
                  //     },
                  //   ),
                  // ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Container(
              height: 248,
              decoration: BoxDecoration(color: AppColors.themeColor),

              child: Stack(
                children: [
                  Image.asset(
                    "assets/images/img_daily_checkin_vector.png",
                    height: 248,
                    width: Get.width,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    height: 248,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    L10Helper.of(context).congratulation,
                                    fontSize: 20,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 6),
                                  CustomText(
                                    L10Helper.of(
                                      context,
                                    ).youHaveCompleteYourDaily,
                                    fontSize: 14,
                                    color: AppColors.whiteColor,
                                    maxLines: 3,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 6),
                                  CustomText(
                                    L10Helper.of(
                                      context,
                                    ).browsAndChooseAnyCoupon,
                                    fontSize: 12,
                                    maxLines: 4,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  SizedBox(height: 14),
                                ],
                              ),
                            ),
                            SizedBox(width: 20),
                            Image.asset(
                              AppAssets.giftIcn,
                              height: 70,
                              width: 70,
                            ),
                          ],
                        ),
                        Container(
                          //height: 90,
                          padding: EdgeInsets.all(15),

                          decoration: BoxDecoration(
                            color: AppColors.whiteColor.withOpacity(0.25),
                            border: Border.all(
                              color: AppColors.whiteColor.withOpacity(0.35),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    "Free Coupon",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 19,
                                    color: AppColors.whiteColor,
                                  ),
                                  SizedBox(height: 3),
                                  Container(
                                    width: 190,

                                    child: CustomText(
                                      "${L10Helper.of(context).timeRemaining} "
                                      "${formatTime(remaining)}",
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.whiteColor,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 14,),
                              Expanded(
                                child: CustomButton(
                                  width: 90,
                                  text: L10Helper.of(context).claim,
                                  onPressed: () {
                                    Get.to(()=>CouponScreen());
                                  },
                                  color: AppColors.whiteColor,
                                  textColor: AppColors.themeColor,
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
            ),
          ],
        ),
      ),
    );
  }

  Widget dailyCheckInDay(int index) {
    return Stack(
      children: [
        Container(
          height: 56,
          width: 47,
          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: Color(0xFFFDF9EB),
            border: Border.all(
              color: (controller.dailyCheckIn[index]['current'])
                  ? Color(0xFFFAA3A9)
                  : (controller.dailyCheckIn[index]['disable'])
                  ? AppColors.transparentColor
                  : Color(0xFFFFF4E6),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Container(
                height: 26,
                width: 26,
                child: Stack(
                  children: [
                    Image.asset(AppAssets.coin, width: 26, height: 26),
                    Center(
                      child: Container(
                        padding: EdgeInsets.all(2),
                        height: 17,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFCC29),
                          shape: BoxShape.circle,
                        ),
                        child: CustomText(
                          "+5",
                          fontSize: 10,
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 1),
              CustomText(
                "${controller.dailyCheckIn[index]['title']}",
                fontSize: 10,
                color: AppColors.textColor,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
        Container(
          height: 56,
          width: 45,
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: (controller.dailyCheckIn[index]['disable'])
                ? AppColors.whiteColor.withAlpha(140)
                : AppColors.transparentColor,

            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ],
    );
  }
}
