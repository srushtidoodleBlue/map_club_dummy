import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/browsw_product/view/browse_product_screen.dart';
import 'package:map_club_new/presentation/map_club_point_task/controller/map_club_point_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

class MapClubPointScreen extends StatefulWidget {
  const MapClubPointScreen({super.key});

  @override
  State<MapClubPointScreen> createState() => _MapClubPointScreenState();
}

class _MapClubPointScreenState extends State<MapClubPointScreen> {
  MapClubPointController controller = Get.put(MapClubPointController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).mapClubPointsTask),
      body: Container(
        child: Column(
          children: [
            SizedBox(height: 8),
            Stack(
              children: [
                Container(
                  height: 113,
                  width: Get.width,
                  child: Image.asset(AppAssets.boostPintBg, fit: BoxFit.cover),
                ),
                Container(
                  height: 113,
                  width: Get.width,

                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 27),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            L10Helper.of(context).completeTaskTo,
                            fontSize: 20,
                            color: AppColors.whiteColor,
                          ),
                          CustomText(
                            L10Helper.of(context).earnMoreMapClubPoints,
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            color: AppColors.whiteColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 11),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return InkWell(
                    focusColor: AppColors.transparentColor,
                    splashColor: AppColors.transparentColor,
                    highlightColor: AppColors.transparentColor,
                    onTap: () {
                      Get.to(() => BrowseProductScreen(title: "BX2"));
                    },
                    child: Container(
                      // height: 97,
                      color: (controller.taskList[index]['status'])
                          ? AppColors.whiteColor
                          : Color(0xFFEEEEEE),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  "+${controller.taskList[index]['points']}",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                  color: (controller.taskList[index]['status'])?AppColors.themeColor:AppColors.blackColor,
                                ),
                                SizedBox(height: 2),
                                CustomText(
                                  controller.taskList[index]['task'],
                                  fontSize: 14,
                                  maxLines: 2,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(height: 6),
                                CustomText(
                                  controller.taskList[index]['subTitle'],
                                  color: AppColors.textColor,
                                  fontSize: 12,
                                  maxLines: 3,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 20),
                          (controller.taskList[index]['isCheckIn'] ?? false)
                              ? Container(
                                  width: 73,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: AppColors.whiteColor,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.themeColor,
                                    ),
                                  ),
                                  child: Center(
                                    child: CustomText(
                                      L10Helper.of(context).checkIn,
                                      fontSize: 12,
                                      color: AppColors.themeColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                )
                              : Row(
                                  children: [
                                    CustomText(
                                      L10Helper.of(context).collected,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: AppColors.textColor,
                                    ),
                                    SizedBox(width: 13),
                                    Image.asset(
                                      AppAssets.arrowNextThin,
                                      height: 12,
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(color: Color(0xFFD1D5DB), height: 1);
                },
                itemCount: controller.taskList.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
