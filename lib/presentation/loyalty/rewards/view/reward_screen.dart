import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/loyalty_rewards/view/loyaltty_reward_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:sizer/sizer.dart';

class RewardScreen extends StatefulWidget {
  const RewardScreen({super.key});

  @override
  State<RewardScreen> createState() => _RewardScreenState();
}

class _RewardScreenState extends State<RewardScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: (3.1).w),
            child: CustomText(
              L10Helper.of(context).viewAll,
              textDecoration:TextDecoration.underline,
              fontWeight: FontWeight.w500,
              fontSize: 13,
              color: AppColors.themeColor,
            ),
          ),
          SizedBox(height: 8,),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
               // mainAxisSpacing: 15,
                mainAxisExtent: 232,
               // crossAxisSpacing: 20,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: (){
                    Get.to(()=>LoyaltyRewardScreen());
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        // border: Border.all(color: AppColors.lightBorderColorColor),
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
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.themeColor,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                CustomButton(
                                  text: L10Helper.of(context).knowMore,
                                  onPressed: () {
                                    Get.to(()=>LoyaltyRewardScreen());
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
                                  width: 12,
                                  height: 10,
                                ),
                                SizedBox(width: 5),
                                CustomText(
                                  "84 ${L10Helper.of(context).couponsLeft}",
                                  fontSize: (6.28).sp,
                                  color: AppColors.themeColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
