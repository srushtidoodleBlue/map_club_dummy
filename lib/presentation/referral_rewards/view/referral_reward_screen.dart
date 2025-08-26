import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

import '../../../utiles/colors.dart';

class ReferralRewardsScreen extends StatefulWidget {
  const ReferralRewardsScreen({super.key});

  @override
  State<ReferralRewardsScreen> createState() => _ReferralRewardsScreenState();
}

class _ReferralRewardsScreenState extends State<ReferralRewardsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).referralReward),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(AppAssets.giftVoucherMapClub),
              SizedBox(height: 28),
              Container(
                width: Get.width,
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                decoration: BoxDecoration(
                  color: Color(0xFFFEF8F9),
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.hintColor.withAlpha(100),
                      blurRadius: 3,
                      offset: Offset(0, 4),
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 200,
                      height: 38,
                      child: DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          radius: Radius.circular(10),
                          dashPattern: [3, 3],
                          strokeWidth: 2,
                          color: AppColors.textColor,
                          padding: EdgeInsets.all(6),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                  "VITDDUC",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                                CustomText(
                                  L10Helper.of(context).copy,
                                  fontSize: 8,
                                  textDecoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 14),
                    Container(
                      width: 200,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.themeColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: CustomText(
                          L10Helper.of(context).share,
                          fontSize: 12,
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              CustomText(
                L10Helper.of(context).shareTheJoy,
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 8),

              CustomText(
                L10Helper.of(context).inviteFriendsAndFamily,
                fontWeight: FontWeight.w400,
                fontSize: 14,
                maxLines: 3,
                color: Color(0xFF636363),
              ),
              SizedBox(height: 37),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                 crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Image.asset(AppAssets.message, height: 24),
                      SizedBox(height: 7),
                      Container(
                        height: 63,
                        width: 2,
                        color: AppColors.themeColor,
                      ),
                      SizedBox(height: 7),

                      Image.asset(AppAssets.giftBox, height: 24),
                    ],
                  ),
                  SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          L10Helper.of(context).shareYourReferral,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                        SizedBox(height: 8),
                        CustomText(
                          L10Helper.of(context).sendYourUniqueReferralCode,
                          maxLines: 2,
                          color: Color(0xFF636363),
                        ),
                        SizedBox(height: 33,),
                        CustomText(
                          L10Helper.of(context).shareYourReferral,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                        SizedBox(height: 8),
                        CustomText(
                          L10Helper.of(context).sendYourUniqueReferralCode,
                          maxLines: 2,
                          color: Color(0xFF636363),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
