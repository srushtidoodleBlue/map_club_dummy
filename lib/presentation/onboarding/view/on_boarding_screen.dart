import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/login/view/login_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/utiles/strings.dart';
import 'package:map_club_new/widgets/Common_widget.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:sizer/sizer.dart';

import '../../../widgets/custom_dialogs.dart';
import '../../dashboard/view/dash_board_screen.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Container(
          child: Stack(
            children: [
              topTriangle(),
              bottomTriangle(),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      L10Helper.of(context).welcomeToMapClub,
                      fontSize: 21.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    SizedBox(height: 20),
                    Image.asset(AppAssets.mapClub, height: 45),
                    SizedBox(height: 60),
                    CustomButton(
                      width: 300,
                      text:
                          "${L10Helper.of(context).login}/${L10Helper.of(context).signUp}",
                      onPressed: () {
                        Get.to(() => LoginScreen());
                      },
                    ),
                    SizedBox(height: 24),
                    CustomButton(
                      width: 300,
                      color: AppColors.whiteColor,
                      borderColor: AppColors.themeColor,
                      isBorder: true,
                      textColor: AppColors.themeColor,

                      text: L10Helper.of(context).exploreWithoutSignIn,
                      onPressed: () {
                        // customSuccessDialog(
                        //   image: AppAssets.check,
                        //   title: L10Helper.of(Get.context!).loginSuccessful,
                        //   subTitle: L10Helper.of(Get.context!).youAreIn,
                        //   isBtn: false,
                        // );
                        Get.offAll(()=>DashBoardScreen());
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
