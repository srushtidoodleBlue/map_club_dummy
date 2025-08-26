import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/gamification/view/gamification_screen.dart';
import 'package:map_club_new/presentation/loyalty/controller/loyalty_controller.dart';
import 'package:map_club_new/presentation/loyalty/level_benifits/controller/level_benifits_controller.dart';
import 'package:map_club_new/presentation/loyalty/rewards/view/reward_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:sizer/sizer.dart';

import '../../../widgets/custom_switch.dart';
import '../level_benifits/view/level_benifits_screen.dart';

class LoyaltyScreen extends StatefulWidget {
  const LoyaltyScreen({super.key});

  @override
  State<LoyaltyScreen> createState() => _LoyaltyScreenState();
}

class _LoyaltyScreenState extends State<LoyaltyScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  LoyaltyController controller = Get.put(LoyaltyController());
  LevelBenefitsController levelBenefitsController = Get.put(
    LevelBenefitsController(),
  );
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      print('tab contoller... ${_tabController.index}');
      controller.update(['indexChange']);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding:  EdgeInsets.symmetric( vertical: 10),
        child: Column(
          children: [
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: (3.1).w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GetBuilder<LoyaltyController>(
                    id: 'indexChange',
                    builder: (controller) {
                      return (_tabController.index == 0)
                          ? GestureDetector(
                        onTap: () {
                          Get.to(() => GamificationScreen());
                        },
                        child: Stack(
                          children: [
                            SizedBox(
                              height: 129,
                              width: Get.width,
                              child: Image.asset(
                                AppAssets.enthusiastSmall,
                                fit: BoxFit.fill,
                              ),
                            ),
                            Container(
                              height: 129,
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
                                  CustomText(
                                    "Hi, Dewi!",
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.whiteColor,
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        height: 70,
                                        width: 70,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Image.asset(
                                          AppAssets.enthusiast,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.all(8),
                                        height: 67,
                                        width: 156,
                                        color: Color(
                                          0xFF101010,
                                        ).withOpacity(0.3),

                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Image.asset(
                                                  AppAssets.pointsColor,
                                                  height: 22,
                                                ),
                                                Row(
                                                  children: [
                                                    CustomText(
                                                      "1200 ",
                                                      fontSize: 20,
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      color:
                                                      AppColors.whiteColor,
                                                    ),
                                                    CustomText(
                                                      L10Helper
                                                          .of(
                                                        context,
                                                      )
                                                          .points,
                                                      fontSize: 12,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                      color:
                                                      AppColors.whiteColor,
                                                    ),
                                                    SizedBox(width: 6),
                                                    Image.asset(
                                                      AppAssets.infoOutline,
                                                      height: 12,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 4),
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                CustomText(
                                                  L10Helper
                                                      .of(
                                                    context,
                                                  )
                                                      .viewMyPoints,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  color: AppColors.whiteColor,
                                                ),
                                                Icon(
                                                  Icons
                                                      .arrow_forward_ios_rounded,
                                                  size: 13,
                                                  color: AppColors.whiteColor,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                          : GetBuilder<LevelBenefitsController>(
                        id: 'levelChange',
                        builder: (controller) {
                          print('${controller.selectedIndex}');
                          return Stack(
                            children: [
                              SizedBox(
                                height: 215,
                                width: Get.width,
                                child: Image.asset(
                                  (levelBenefitsController.selectedIndex == 0)
                                      ? AppAssets.entreeBg
                                      : (levelBenefitsController
                                      .selectedIndex ==
                                      1)
                                      ? AppAssets.explorertBg
                                      : (levelBenefitsController
                                      .selectedIndex ==
                                      2)
                                      ? AppAssets.enthusiastBg
                                      : (levelBenefitsController
                                      .selectedIndex ==
                                      3)
                                      ? AppAssets.esteemBg
                                      : AppAssets.eliteBg,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Container(
                                height: 215,
                                width:Get.width,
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
                                    CustomText(
                                      "Hi, Dewi!",
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.whiteColor,
                                    ),
                                    SizedBox(height: 7),
                                    Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 70,
                                          width: 70,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Image.asset(
                                            (levelBenefitsController
                                                .selectedIndex ==
                                                0)
                                                ? AppAssets.entree
                                                : (levelBenefitsController
                                                .selectedIndex ==
                                                1)
                                                ? AppAssets.explore
                                                : (levelBenefitsController
                                                .selectedIndex ==
                                                2)
                                                ? AppAssets.enthusiast
                                                : (levelBenefitsController
                                                .selectedIndex ==
                                                3)
                                                ? AppAssets.esteem
                                                : AppAssets.elite,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              CustomText(
                                                L10Helper
                                                    .of(
                                                  context,
                                                )
                                                    .yourClubLevel,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.whiteColor,
                                              ),
                                              Row(
                                                children: [
                                                  CustomText(
                                                    controller
                                                        .benefitsLevel[controller
                                                        .selectedIndex]['title'],
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.whiteColor,
                                                  ),
                                                  SizedBox(width: 4),
                                                  Image.asset(
                                                    AppAssets.infoOutline,
                                                    height: 20,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 7),
                                              Row(
                                                children: [
                                                  CustomText(
                                                    L10Helper
                                                        .of(
                                                      context,
                                                    )
                                                        .yourSpending,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                    color: AppColors.whiteColor,
                                                  ),
                                                  SizedBox(width: 8),
                                                  CustomText(
                                                    "IDR 2,649,895.50",
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 12,
                                                    color: AppColors.whiteColor,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 4),
                                              SizedBox(
                                                height: 4,
                                                child: LinearProgressIndicator(
                                                  value: 0.3,
                                                  borderRadius:
                                                  BorderRadius.circular(2),
                                                  color: AppColors.whiteColor,
                                                  backgroundColor: Color(
                                                    0xFFC7C7C7,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 8),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment
                                                    .spaceBetween,
                                                children: [
                                                  CustomText(
                                                    "IDR 3 mio",
                                                    fontSize: 10.5,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.whiteColor,
                                                  ),
                                                  CustomText(
                                                    "IDR 30 mio",
                                                    fontSize: 10.5,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.whiteColor,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 18),
                                    Container(
                                      //height: 24,
                                      width: Get.width,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 4
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: Color(
                                          0xFF101010,
                                        ).withOpacity(0.3),
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          (controller.benefitsLevel[controller
                                              .selectedIndex]['isLock']) ?
                                          Image.asset(
                                            AppAssets.lock, height: 20, width: 20,) :
                                          (controller.benefitsLevel[controller
                                              .selectedIndex]['isTrue']) ?
                                          Image.asset(
                                            AppAssets.greenCheck,
                                            height: 16,
                                            width: 16,
                                          ) : Container(),
                                          (controller.benefitsLevel[controller
                                              .selectedIndex]['isLock'] ||
                                              controller.benefitsLevel[controller
                                                  .selectedIndex]['isTrue'])
                                              ? SizedBox(width: 8) : Container(),
                                          Expanded(
                                            child:  (controller.selectedIndex == 0)
                                                ? RichText(text: TextSpan(
                                                style: TextStyle(fontSize: 11.5,
                                                    fontWeight: FontWeight.w400),
                                                text: "Great! You have been passed ",
                                                children: [
                                                  TextSpan(
                                                      text: "Explorer",

                                                    style: TextStyle(fontSize: 11.5,fontWeight: FontWeight.w600)
                                                  ),
                                                  TextSpan(text: " level!!",style: TextStyle(fontSize: 11.5,fontWeight: FontWeight.w400))
                                                ]
                                            ),
                                            )
                                                : CustomText(
                                              controller.benefitsLevel[controller
                                                  .selectedIndex]['msg'],
                                              fontSize: 11.5,
                                              maxLines: 3,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.whiteColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 5,),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(height: 12),
                  Container(
                    height: 44,
                    width: 353,
                    decoration: BoxDecoration(
                      color: AppColors.lightRedColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TabBar(
                      dividerHeight: 0,
                      controller: _tabController,
                      padding: EdgeInsets.zero,
                      indicatorPadding: EdgeInsets.zero,
                      indicator: BoxDecoration(
                        color: AppColors.themeColor,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      labelPadding: EdgeInsets.zero,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: AppColors.whiteColor,

                      unselectedLabelColor: Color(0xFF181717),
                      tabs: [
                        Tab(text: L10Helper
                            .of(context)
                            .rewards),
                        Tab(text: L10Helper
                            .of(context)
                            .levelBenefits),
                      ],
                    ),
                  ),
                  SizedBox(height: 22),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,

                children: [RewardScreen(), LevelBenefitsScreen()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
