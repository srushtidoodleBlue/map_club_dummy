import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

import '../../../utiles/colors.dart';


class PointHistoryScreen extends StatefulWidget {
  const PointHistoryScreen({super.key});

  @override
  State<PointHistoryScreen> createState() => _PointHistoryScreenState();
}

class _PointHistoryScreenState extends State<PointHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      // print('tab contoller... ${_tabController.index}');
      // controller.update(['indexChange']);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).pointsHistory),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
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
                  Tab(text: L10Helper.of(context).activePoints),
                  Tab(text: L10Helper.of(context).expiringPoints),
                ],
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: TabBarView(
                controller: _tabController,

                children: [activePoint(), expirePoints()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget activePointsCard() {
    return Container(
      height: 118,
      width: Get.width,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withAlpha(100),
            blurRadius: 2,
            offset: Offset(0, 0),
          ),
        ],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText("13 June 2025", fontWeight: FontWeight.w600, fontSize: 14),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Color(0xFFEAECF0)),
              color: Color(0xFFF9FAFB),
            ),
            child: Row(
              children: [
                Expanded(
                  child: CustomText(
                    "Earn Daily Foodhall Istana Sahid Sudirman Jakarta".toUpperCase(),
                    fontSize: 13.5,
                    maxLines: 3,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 18),
                CustomText(
                  "+25",
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color(0xFF43C311),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget activePoint() {
    return ListView.separated(
      separatorBuilder: (context, index) {
        return SizedBox(height: 16);
      },
      itemCount: 10,
      itemBuilder: (context, index) {
        return activePointsCard();
      },
    );
  }

  Widget expirePoints() {
    return Container(
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 110,
                width: Get.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                  border: Border.all(color: AppColors.whiteColor.withAlpha(40)),
                  gradient: LinearGradient(
                    colors: [Color(0xFF5B0F18), Color(0xFFC12033)],
                  ),
                ),
                // child: Image.asset(AppAssets.enthusiastSmall, fit: BoxFit.fill,),
              ),
              Container(
                height: 110,
                width: Get.width,
                child: Image.asset(AppAssets.pointCardFigure, fit: BoxFit.fill),
              ),

              Container(
                height: 110,
                width: Get.width,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset(AppAssets.pointsWhite, height: 28),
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
                    SizedBox(height: 10),
                    CustomText(
                      "200 points expiring on 31/12/2025",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.whiteColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(height: 16);
              },
              itemCount: 10,
              itemBuilder: (context, index) {
                return expirePointsCard();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget expirePointsCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(4),
      ),
      height: 147,

      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            "13 June 2025",
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Color(0xFF101828),
          ),
          SizedBox(height: 13),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 98,
                height: 18,
                decoration: BoxDecoration(
                  color: Color(0xFFE2263C),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Center(
                  child: CustomText(
                    "Expires in 5 Days!",
                    fontSize: 10,
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              CustomText(
                "Use by 31st July 2025",
                color: AppColors.darkTextColor,
                fontSize: 10,
                fontWeight: FontWeight.w300,
              ),
            ],
          ),
          SizedBox(height: 12,),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Color(0xFFEAECF0)),
              color: Color(0xFFF9FAFB),
            ),
            child: Row(
              children: [
                Expanded(
                  child: CustomText(
                    "Earn Daily Foodhall Istana Sahid Sudirman Jakarta".toUpperCase(),
                    fontSize: 14,
                    maxLines: 3,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 18),
                CustomText(
                  "+25",
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color(0xFF43C311),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
