import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;
  final Color? bgColor;
  final Color? icnColor;
  final bool? isSearch;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    this.bgColor,
    this.icnColor,
    this.isSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: (Platform.isIOS) ? 85 : 70,
      decoration: BoxDecoration(
        color: bgColor ?? AppColors.whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: 10,
          bottom: (Platform.isIOS) ? 20 : 10,
          left: (Platform.isIOS) ? 10 : 0,
          right: (Platform.isIOS) ? 10 : 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(AppAssets.home, "Home", 0),
            SizedBox(width: 5),

            _buildNavItem(AppAssets.category, "Categories", 1),
            SizedBox(width: 5),

            GestureDetector(
              onTap: () => onTabSelected(4),
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.themeColor,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Center(
                    child: Image.asset(
                      AppAssets.search,
                      height: 22,
                      color: AppColors.whiteColor,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 5),

            _buildNavItem(AppAssets.loyalty, "Loyalty", 2),
            SizedBox(width: 5),

            _buildNavItem(AppAssets.profile, "Profile", 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String image, String label, int index) {
    final bool isSelected = index == selectedIndex;
    return GestureDetector(
      onTap: () => onTabSelected(index),
      child: Container(
        width: 60,
        height: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              color:
                  icnColor ??
                  (isSelected
                      ? Get.context!.theme.primaryColor
                      : AppColors.unselectedColor),
              height: 22,
              width: 22,
            ),
            const SizedBox(height: 4),
            CustomText(
              label,
              fontSize: 10,
              color: isSelected
                  ? Get.context!.theme.primaryColor
                  : AppColors.unselectedColor,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Container(
                width: 7,
                height: 3,
                decoration: BoxDecoration(
                  color: (isSelected)
                      ? Get.context!.theme.primaryColor
                      : AppColors.transparentColor,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
