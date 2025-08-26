import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/clothing_size_guide/controller/clothing_size_controller.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../const/app_constant.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_text_widget.dart';

class ClothingSizeScreen extends StatefulWidget {
  final String? code;

  const ClothingSizeScreen({super.key, this.code});

  @override
  State<ClothingSizeScreen> createState() => _ClothingSizeScreenState();
}

class _ClothingSizeScreenState extends State<ClothingSizeScreen> {
  ClothingSizeController controller = Get.put(ClothingSizeController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: BackArrowAppBar(title: L10Helper.of(context).clothingSizeGuide),
        body: Column(
          children: [
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Stack(
                children: [
                  // Full-width grey line as divider
                  const Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Divider(color: Colors.grey, height: 1, thickness: 1),
                  ),
                  TabBar(
                    padding: EdgeInsets.zero,
                    unselectedLabelColor: AppColors.hintColor,
                    dividerColor: AppColors.dividerColor,
                    indicatorAnimation: TabIndicatorAnimation.linear,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 10),
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorPadding: EdgeInsets.zero,
                    unselectedLabelStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      fontFamily: AppConstant.dmSans,
                    ),
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      fontFamily: AppConstant.dmSans,
                    ),
                    tabs: [
                      tabs(name: L10Helper.of(context).sizing),
                      tabs(name: L10Helper.of(context).measuringGuide),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: TabBarView(children: [sizingTab(), measuringTab()]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tabs({String? name}) {
    return Tab(text: name);
  }

  Widget sizingTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        CustomText(
          L10Helper.of(context).theFollowing,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          maxLines: 5,
          color: const Color(0xFF434343),
        ),
        const SizedBox(height: 20),
        CustomText(
          L10Helper.of(context).sizeGuide,
          fontWeight: FontWeight.w400,
          fontSize: 16,
        ),
        const SizedBox(height: 20),
        const Divider(height: 1, thickness: 2, color: Color(0xFFE6E6E6)),
        Container(
          height: 35,
          color: const Color(0xFFF7F7F7),
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: CustomText(
                    L10Helper.of(context).size,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: CustomText(
                    L10Helper.of(context).chestCm,
                    fontSize: 13,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: CustomText(
                    L10Helper.of(context).waistCm,
                    fontSize: 13,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: CustomText(
                    L10Helper.of(context).chestInch,
                    fontSize: 13,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 2, color: Color(0xFFE6E6E6)),
        sizeRow(size: "Xs", chestCm: "96", chestInch: "37.8", waistCm: "76"),
        const Divider(height: 1, thickness: 2, color: Color(0xFFE6E6E6)),
        sizeRow(size: "Xs", chestCm: "96", chestInch: "37.8", waistCm: "76"),
        const Divider(height: 1, thickness: 2, color: Color(0xFFE6E6E6)),
        sizeRow(size: "Xs", chestCm: "96", chestInch: "37.8", waistCm: "76"),
        const Divider(height: 1, thickness: 2, color: Color(0xFFE6E6E6)),
        sizeRow(size: "Xs", chestCm: "96", chestInch: "37.8", waistCm: "76"),
        const Divider(height: 1, thickness: 2, color: Color(0xFFE6E6E6)),
      ],
    );
  }

  Widget measuringTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        CustomText(
          L10Helper.of(context).listedFor,
          fontSize: (11.5).sp,
          color: const Color(0xFF434343),
          maxLines: 5,
          fontWeight: FontWeight.w400,
        ),
        const SizedBox(height: 20),
        measuringTitleVal(
          L10Helper.of(context).waist,
          L10Helper.of(context).measureTheSlimmest,
        ),
        const SizedBox(height: 20),
        measuringTitleVal(
          L10Helper.of(context).bust,
          L10Helper.of(context).measureAround,
        ),
        const SizedBox(height: 20),
        measuringTitleVal(
          L10Helper.of(context).hips,
          L10Helper.of(context).measureThePoint,
        ),
      ],
    );
  }

  Widget sizeRow({
    String? size,
    String? chestCm,
    String? waistCm,
    String? chestInch,
    FontWeight? fontWeight,
  }) {
    return Container(
      height: 35,
      color: const Color(0xFFF7F7F7),
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: CustomText(
                size,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: CustomText(
                chestCm,
                fontSize: 13,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: CustomText(
                waistCm,
                fontSize: 13,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: CustomText(
                chestInch,
                fontSize: 13,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget measuringTitleVal(String title, String val) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          title,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: AppColors.blackColor,
        ),
        const SizedBox(height: 8),
        CustomText(
          val,
          color: AppColors.darkTextColor,
          fontWeight: FontWeight.w400,
          fontSize: (11.5).sp,
          maxLines: 3,
        ),
      ],
    );
  }
}
