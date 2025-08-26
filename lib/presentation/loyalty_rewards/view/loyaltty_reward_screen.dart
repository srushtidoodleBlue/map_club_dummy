import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/loyalty_rewards/controller/loyalty_rewards.dart';
import 'package:map_club_new/presentation/loyalty_rewards/rewards_detail/view/reward_detail_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:sizer/sizer.dart';

import '../../../widgets/custom_button.dart';
import '../../filter_menu/controller/filter_menu_controller.dart';
import '../../filter_menu/view/filter_menu.dart';
import '../../sorting_menu/view/sorting_menu_screen.dart';

class LoyaltyRewardScreen extends StatefulWidget {
  const LoyaltyRewardScreen({super.key});

  @override
  State<LoyaltyRewardScreen> createState() => _LoyaltyRewardScreenState();
}

class _LoyaltyRewardScreenState extends State<LoyaltyRewardScreen> {
  FilterMenuController filterMenuController = Get.put(FilterMenuController());
  LoyaltyRewardsController controller =Get.put(LoyaltyRewardsController());
  AutoScrollController? scrollController;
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
      appBar: BackArrowAppBar(title: L10Helper.of(context).rewards,),
      body: Container(
        child: GetBuilder<LoyaltyRewardsController>(
            id: 'filterMenuOpened',
            builder: (controller) {
            return Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 55,
                      decoration:
                      const BoxDecoration(color: AppColors.whiteColor, boxShadow: [
                        BoxShadow(
                          color: Color(0xFFF3F2EE),
                          blurRadius: 2,
                          offset: Offset(0, 3),
                        )
                      ]),
                      child: Row(
                        children: [
                          Expanded(child: GetBuilder<LoyaltyRewardsController>(

                              id: 'sorting',
                              builder: (controller) {
                                return SortingMenuOption(
                                  offset: Offset(-50,40),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CustomText(
                                        L10Helper
                                            .of(context)
                                            .sort,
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
                                  selectedSorting:controller.sortingLoyalty,

                                  onSelected:
                                      (val) {
                                    controller.sortingLoyalty=val;
                                    controller.update(['sorting']);
                                  },
                                );
                              }
                          )),
                          const VerticalDivider(
                            color: AppColors.dividerColor,
                          ),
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
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              //notMember()

                              SizedBox(height: 12,),
                              Container(
                                height: 44,
                                child: ListView.separated(
                                  controller: scrollController,
                                  itemCount: controller.categories.length,
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder: (context, index) {
                                    return GetBuilder<LoyaltyRewardsController>(
                                      id: 'selectCategory',
                                      builder: (controller) {
                                        return AutoScrollTag(
                                          key: ValueKey(index),
                                          controller: scrollController!,
                                          index: index,
                                          child: GestureDetector(
                                            onTap: () {
                                              scrollController!.scrollToIndex(
                                                index,
                                                preferPosition: AutoScrollPosition.middle,
                                              );
                                              print('tapped......');
                                              controller.selectedCategory =
                                              controller.categories[index];
                                              controller.update(['selectCategory']);
                                            },
                                            child: Container(
                                              height: 40,
                                              padding: const EdgeInsets.symmetric(horizontal: 12),
                                              decoration: BoxDecoration(
                                                color: AppColors.whiteColor,
                                                border: Border.all(
                                                  color:
                                                  (controller.selectedCategory ==
                                                      controller.categories[index])
                                                      ? context.theme.primaryColor
                                                      : AppColors.lightBorderColorColor,
                                                ),
                                                borderRadius: BorderRadius.circular(25),
                                              ),
                                              child: Center(
                                                child: Row(
                                                  children: [
                                                    Center(
                                                      child: CustomText(
                                                        controller.categories[index],
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                  separatorBuilder: (BuildContext context, int index) {
                                    return SizedBox(width: 8);
                                  },
                                ),
                              ),
                              SizedBox(height: 16,),
                              Expanded(
                                child: GridView.builder(
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 8,
                                    mainAxisExtent: 220,
                                    crossAxisSpacing: 20,
                                  ),
                                  itemBuilder: (context, index) {
                                    return GestureDetector(
                                      onTap: (){
                                        Get.to(()=>RewardDetailScreen());
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.whiteColor,
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.shadowColor.withOpacity(0.2),
                                              offset: Offset(0, 3),
                                              blurRadius: 1,
                                              spreadRadius: 1,
                                            ),
                                          ],
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                          children: [
                                            Container(
                                              height: 90,
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(10),
                                                  topLeft: Radius.circular(10),
                                                ),
                                                child: Image.asset(
                                                  "assets/static/img_every_day_deal_banner.png",
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 8),
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: (1.5).w),
                                              child: Column(
                                                children: [
                                                  CustomText(
                                                    "Cold Stone: Special Prize 50K for love it Ice cream",
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: (8.9).sp,
                                                    maxLines: 2,
                                                  ),
                                                  SizedBox(height: 4),
                                                  Row(
                                                    children: [
                                                      Image.asset(AppAssets.enthusiast, height: 16),
                                                      SizedBox(width: 8),
                                                      CustomText(
                                                        "ENTHUSIAST",
                                                        fontSize: 9.5,
                                                        fontWeight: FontWeight.w600,
                                                        color: AppColors.themeColor,
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 8),
                                                  CustomButton(
                                                    text: L10Helper.of(context).knowMore,
                                                    onPressed: () {
                                                      Get.to(()=>RewardDetailScreen());
                                                    },
                                                    height: 30,
                                                    isBorder: true,
                                                    borderColor: AppColors.themeColor,
                                                    color: AppColors.whiteColor,
                                                    textColor: AppColors.themeColor,
                                                    fontSize: 11.sp,
                                                  ),
                                                  SizedBox(height: 8),
                                                ],
                                              ),
                                            ),
                                            Spacer(),
                                            Container(
                                              padding: EdgeInsets.symmetric(horizontal: 12),
                                              height: 24,
                                              decoration: BoxDecoration(
                                                color: Color(0xFFF9E9EB),
                                                borderRadius: BorderRadius.only(
                                                  bottomRight: Radius.circular(10),
                                                  bottomLeft: Radius.circular(10),
                                                ),
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    AppAssets.couponsHome,
                                                    width: 15,
                                                    height: 13.5,
                                                  ),
                                                  SizedBox(width: 5),
                                                  CustomText(
                                                    "84 ${L10Helper.of(context).couponsLeft}",
                                                    fontSize: (7.3).sp,
                                                    color: AppColors.themeColor,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ],
                                              ),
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
                      ),
                    ),
                  ],
                ),
                (controller.isFilterMenuOpened)?Align(
                    alignment: Alignment.bottomCenter,
                    child: FilterMenu(onClose: (){
                      controller.isFilterMenuOpened=false;
                      controller.update(['filterMenuOpened']);
                    },)):Container(height: 0,width: 0,)

              ],
            );
          }
        ),
      ),
    );
  }
  Widget notMember(){
    return Column(
      children: [
        Image.asset(AppAssets.gift, height: 145),
        SizedBox(height: 16),
        CustomText(
          L10Helper.of(context).youDontHAveAnyRewards,
          fontWeight: FontWeight.w400,
          fontSize: 20,
        ),
        SizedBox(height: 18),
        CustomText(
          L10Helper.of(context).becameAMapClubMember,
          fontSize: 14,
          textAlign: TextAlign.center,
          fontWeight: FontWeight.w400,
          color: AppColors.darkTextColor,
          maxLines: 3,
        ),
        SizedBox(height: 32),
        Container(
          height: 40,
          width: 230,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColors.themeColor,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppAssets.rewards, height: 16, width: 16),
              SizedBox(width: 3),
              CustomText(
                L10Helper.of(context).becomeAMember,
                fontSize: 16,
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
