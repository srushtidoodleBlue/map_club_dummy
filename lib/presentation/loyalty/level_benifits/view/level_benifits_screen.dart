import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/loyalty/level_benifits/controller/level_benifits_controller.dart';
import 'package:map_club_new/presentation/map_club_multiverse/view/map_club_multiverse_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:sizer/sizer.dart';

class LevelBenefitsScreen extends StatefulWidget {
  const LevelBenefitsScreen({super.key});

  @override
  State<LevelBenefitsScreen> createState() => _LevelBenefitsScreenState();
}

class _LevelBenefitsScreenState extends State<LevelBenefitsScreen> {
  LevelBenefitsController controller = Get.put(LevelBenefitsController());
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
    return Container(
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: (3.1).w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 40,
              child: ListView.separated(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return AutoScrollTag(
                    key: ValueKey(index),
                    controller: scrollController!,
                    index: index,
                    child: InkWell(
                      highlightColor: AppColors.transparentColor,
                      splashColor: AppColors.transparentColor,
                      focusColor: AppColors.transparentColor,
                      onTap: () {
                        scrollController!.scrollToIndex(
                          index,
                          preferPosition: AutoScrollPosition.middle,
                        );
                        controller.selectedIndex = index;
                        controller.update(["levelChange"]);
                      },
                      child: GetBuilder<LevelBenefitsController>(
                        id: "levelChange",
                        builder: (controller) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: controller.selectedIndex == index
                                    ? AppColors.themeColor
                                    : AppColors.transparentColor,
                              ),
                            ),
                            height: 44,
                            child: Row(
                              children: [
                                Image.asset(
                                  AppAssets.level,
                                  height: 16,
                                  width: 13,
                                  color: controller.selectedIndex == index
                                      ? AppColors.themeColor
                                      : AppColors.textColor.withOpacity(0.6),
                                ),
                                SizedBox(width: 8),
                               CustomText(
                                  controller.benefitsLevel[index]['title'],
                                  fontSize: 14,
                                  color: controller.selectedIndex == index
                                      ? AppColors.themeColor
                                      : AppColors.textColor.withOpacity(0.6),
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(width: 12),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 15,
                                  color: controller.selectedIndex == index
                                      ? AppColors.themeColor
                                      : AppColors.textColor.withOpacity(0.6),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(width: 3);
                },
                itemCount: controller.benefitsLevel.length,
              ),
            ),
            SizedBox(height: 18),
            CustomText(
              "For every IDR 10K purchase",
              fontWeight: FontWeight.w500,
              fontSize: 19,
              color: AppColors.darkTextColor,
            ),
            SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return InkWell(
                          splashColor: AppColors.transparentColor,
                          highlightColor: AppColors.transparentColor,
                          focusColor: AppColors.transparentColor,
                          hoverColor: AppColors.transparentColor,
                          onTap: (){
                            Get.to(()=>MapClubMultiVerseScreen());
                          },
                          child: Stack(
                            children: [
                              Container(
                                height: 105,
                                padding: EdgeInsets.only(
                                  bottom: 10,
                                  top: 10,
                                  left: 10,
                                  right: 10,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: AppColors.whiteColor,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          AppAssets.bedminton,
                                          height: 60,
                                          width: 60,
                                        ),
                                        SizedBox(width: 8),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CustomText(
                                              "Active Universe",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.blackColor,
                                            ),
                                            SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  AppAssets.checkRound,
                                                  height: 15,
                                                  width: 15,
                                                ),
                                                SizedBox(width: 5),
                                                CustomText(
                                                  "2 Coupons Available",
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xFF28600F),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 3),
                                            CustomText(
                                              "25 points (full price) | 10 points",
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            CustomText(
                                              "(discounter price)",
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            SizedBox(height: 3,),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 23,
                                      color: AppColors.textColor,
                                    ),
                                  ],
                                ),
                              ),
                              GetBuilder<LevelBenefitsController>(
                                id:'levelChange',
                                builder: (controller) {
                                  return Visibility(
                                    visible: controller.selectedIndex==1,
                                    child: Container(
                                      height: 105,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: AppColors.whiteColor.withAlpha(190),
                                      ),
                                    ),
                                  );
                                }
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 12);
                      },
                      itemCount: 3,
                    ),
                    SizedBox(height: 12),
                    CustomText(
                      "Get 25k Welcome Bonus !",
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: 12),
                    CustomText(
                      "Shop IDR 1.5M (IDR 250k for Foodhall) on your first purchase in every universe and enjoy your 25k welcome bonus!",
                      fontSize: 14,
                      maxLines: 3,
                      fontWeight: FontWeight.w500,
                      color: AppColors.borderColor,
                    ),
                    SizedBox(height: 12),
                    content(L10Helper.of(context).faq, () {}),
                    SizedBox(height: 8),
                    content(L10Helper.of(context).allTransaction, () {}),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget content(String name, Function onTap) {
    return Container(
      color: AppColors.whiteColor,
      padding: EdgeInsets.symmetric(vertical: 17, horizontal: 16),
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
            name,
            fontWeight: FontWeight.w400,
            fontSize: 16,
            color: AppColors.blackColor,
          ),
          Image.asset(AppAssets.arrowNext, height: 24),
        ],
      ),
    );
  }
}
