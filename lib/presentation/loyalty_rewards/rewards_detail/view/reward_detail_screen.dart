import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/loyalty_rewards/rewards_detail/controller/reward_detail_controller.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:sizer/sizer.dart';

import '../../../../const/app_constant.dart';
import '../../../../utiles/assets.dart';
import '../../../../widgets/common_widgets.dart';

class RewardDetailScreen extends StatefulWidget {
  const RewardDetailScreen({super.key});

  @override
  State<RewardDetailScreen> createState() => _RewardDetailScreenState();
}

class _RewardDetailScreenState extends State<RewardDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  RewardDetailController controller = Get.put(RewardDetailController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).rewardsDetail),
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              decoration: BoxDecoration(
                color: AppColors.lightBgColor,
                border: Border(
                  bottom: BorderSide(color: AppColors.lightBorderColorColor),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowColor.withOpacity(0.4),
                    offset: Offset(0, 3),
                    blurRadius: 3,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Image.asset("assets/static/img_banner_detail.png"),
                  SizedBox(height: 24),
                  CustomText(
                    "Cold Stone: Special Prize 50K for Love it ice cream",
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    maxLines: 2,
                  ),
                  SizedBox(height: 11),
                  CustomText(
                    "Valid till 31 December 2025",
                    fontSize: 15,
                    color: AppColors.hintColor,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    TabBar(
                      padding: EdgeInsets.zero,
                      // isScrollable: true,
                      unselectedLabelColor: AppColors.textColor,
                      unselectedLabelStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppConstant.dmSans,
                      ),
                      dividerColor: AppColors.dividerColor,
                      indicatorAnimation: TabIndicatorAnimation.linear,
                      // tabAlignment: TabAlignment.start,
                      labelPadding: const EdgeInsets.symmetric(horizontal: 10),
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorPadding: EdgeInsets.zero,
                      labelStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppConstant.dmSans,
                      ),
                      controller: tabController,
                      tabs: [
                        tabs(name: L10Helper.of(context).howToUse),
                        tabs(name: L10Helper.of(context).termsConditions),
                      ],
                    ),
                    SizedBox(height: 12),
                    Expanded(
                      child: TabBarView(
                        controller: tabController,
                        children: [
                          Container(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  CustomText(
                                    "Get more of what you love!\n\nAs a special reward for your purchases, "
                                    "The Body Shop is offering an exclusive Buy 2, Get 1 Free deal on selected products. "
                                    "Stock up on your favorite cruelty-free skincare, body care, or fragrances and get an"
                                    " extra treat—on us!\n\nHow to Use:",
                                    maxLines: 200,
                                    color: AppColors.textColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                  points(
                                    "In order to use, just click on the “Redeem now” "
                                    "button.",
                                  ),
                                  points(
                                    "Select this voucher and present it at checkout (in-store or online).",
                                  ),
                                  points(
                                    "You can access this through your rewards section",
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  points(
                                    "Get special price 50K for Love It Ice Cream (from normal price 70K) by becoming a MAPCLUB member",
                                  ),
                                  points("Valid everyday"),
                                  points("Program valid 31 December 2025"),
                                  points(
                                    "Valid at all Cold Stone Indonesia stores",
                                  ),
                                  points(
                                    "Valid for 1x transaction/store this month only",
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                    SafeArea(
                      bottom: true,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: CustomButton(
                          text: L10Helper.of(context).redeemNow,
                          onPressed: () {
                            Get.dialog(
                              Dialog(
                                insetPadding: EdgeInsets.symmetric(
                                  horizontal: 25,
                                ),
                                child: Stack(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 24,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,

                                        children: [
                                          Align(
                                            alignment: Alignment.topRight,
                                            child: InkWell(
                                              splashColor:
                                                  AppColors.transparentColor,
                                              highlightColor:
                                                  AppColors.transparentColor,
                                              focusColor:
                                                  AppColors.transparentColor,
                                              onTap: () {
                                                Get.back();
                                              },
                                              child: Icon(
                                                Icons.close,
                                                color: AppColors.darkTextColor,
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 25),
                                          CustomText(
                                            L10Helper.of(
                                              context,
                                            ).areYouSureToUSeCoupon,
                                            fontSize: (4.5).w,
                                            maxLines: 2,
                                            textAlign: TextAlign.start,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          SizedBox(height: 16),
                                          CustomText(
                                            L10Helper.of(
                                              context,
                                            ).onceThisCouponIsUsedIt,
                                            fontSize: (3.2).w,
                                            textAlign: TextAlign.start,
                                            fontWeight: FontWeight.w500,
                                            maxLines: 3,
                                          ),
                                          SizedBox(height: 20),
                                          Container(
                                            height: 44,
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: CustomButton(
                                                    text: L10Helper.of(
                                                      context,
                                                    ).notNow,
                                                    onPressed: () {
                                                      Get.back();
                                                    },
                                                    borderColor:
                                                        AppColors.themeColor,
                                                    textColor: AppColors.themeColor,
                                                    isBorder: true,
                                                    fontSize: 13,

                                                    color: AppColors.whiteColor,
                                                  ),
                                                ),
                                                SizedBox(width: 10),
                                                Expanded(
                                                  child: CustomButton(
                                                    fontSize: 13,
                                                    text: L10Helper.of(
                                                      context,
                                                    ).redeem,
                                                    onPressed: () {
                                                      Get.back();
                                                      Get.dialog(
                                                        Dialog(
                                                          insetPadding:
                                                              EdgeInsets.symmetric(
                                                                horizontal: 25,
                                                              ),

                                                          child: Stack(
                                                            children: [
                                                              Container(
                                                                padding:
                                                                    EdgeInsets.symmetric(
                                                                      horizontal: 20,
                                                                      vertical: 24,
                                                                    ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  mainAxisSize:
                                                                      MainAxisSize.min,
                                                                  children: [
                                                                    Align(
                                                                      alignment:
                                                                          Alignment
                                                                              .topRight,
                                                                      child: InkWell(
                                                                        splashColor:
                                                                            AppColors
                                                                                .transparentColor,
                                                                        highlightColor:
                                                                            AppColors
                                                                                .transparentColor,
                                                                        focusColor:
                                                                            AppColors
                                                                                .transparentColor,
                                                                        onTap: () {
                                                                          Get.back();
                                                                        },
                                                                        child: Icon(
                                                                          Icons.close,
                                                                          color: AppColors
                                                                              .darkTextColor,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      height: 25,
                                                                    ),
                                                                    CustomText(
                                                                      L10Helper.of(
                                                                        context,
                                                                      ).markCouponAsUSed,
                                                                      fontSize: (4.5).w,
                                                                      maxLines: 2,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                    SizedBox(height: 8),
                                                                    CustomText(
                                                                      L10Helper.of(
                                                                        context,
                                                                      ).thisActionCanNotBe,
                                                                      fontSize: (3.2).w,

                                                                      color: AppColors.textColor,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      maxLines: 3,
                                                                    ),
                                                                    SizedBox(height: 8),
                                                                    CustomText(
                                                                      L10Helper.of(
                                                                        context,
                                                                      ).pleaseInputTheStoreCode,
                                                                      fontSize: (3.5).w,
                                                                      color: Color(
                                                                        0xFFAFAFAF,
                                                                      ),
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400,
                                                                      maxLines: 3,
                                                                    ),
                                                                    SizedBox(
                                                                      height: 20,
                                                                    ),
                                                                    CustomTextField(
                                                                      controller
                                                                          .storeCode,
                                                                      hintText:
                                                                          L10Helper.of(
                                                                            context,
                                                                          ).storeCode,
                                                                      borderColor:
                                                                          Color(
                                                                            0xFFD9D9D9,
                                                                          ),
                                                                    ),
                                                                    SizedBox(
                                                                      height: 20,
                                                                    ),
                                                                    CustomButton(
                                                                      text:
                                                                          L10Helper.of(
                                                                            context,
                                                                          ).redeemNow,
                                                                      onPressed: () {
                                                                        Get.back();
                                                                      },
                                                                    ),
                                                                    SizedBox(
                                                                      height: 20,
                                                                    ),
                                                                    Center(
                                                                      child: GestureDetector(
                                                                        onTap: (){
                                                                          Get.back();
                                                                        },
                                                                        child: CustomText(
                                                                          L10Helper.of(
                                                                            context,
                                                                          ).notNow,
                                                                          fontSize: 16,
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w500,
                                                                        ),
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
                                                      );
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
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget points(text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        circle(),
        const SizedBox(width: 15),
        Expanded(
          child: CustomText(
            text,
            color: AppColors.textColor,
            maxLines: 4,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget tabs({String? name}) {
    return Tab(text: name);
  }
}
