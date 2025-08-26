// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:map_club_new/common_controller/localization_helper.dart';
// import 'package:map_club_new/presentation/login/view/login_screen.dart';
// import 'package:map_club_new/presentation/signup/view/signup_screen.dart';
// import 'package:map_club_new/splash_screen/controller/splash_controller.dart';
// import 'package:map_club_new/utiles/assets.dart';
// import 'package:map_club_new/utiles/colors.dart';
// import 'package:map_club_new/widgets/common_widget.dart';
// import 'package:map_club_new/widgets/custom_button.dart';
// import 'package:map_club_new/widgets/custom_text_widget.dart';
// import 'package:sizer/sizer.dart';
//
// import '../../common_controller/select_country_controller.dart';
//
// // class SplashScreen extends StatefulWidget {
// //   const SplashScreen({super.key});
// //
// //   @override
// //   State<SplashScreen> createState() => _SplashScreenState();
// // }
// //
// // class _SplashScreenState extends State<SplashScreen> {
// //   SplashController controller = Get.put(SplashController());
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: SizedBox(
// //         height: Get.height,
// //         width: Get.width,
// //         child: Stack(
// //           alignment: Alignment.center,
// //           children: [
// //             // Background triangles bottomRight
// //             Positioned(bottom: 0, left: 0, child: bottomTriangle()),
// //
// //             /// Background triangle topLeft
// //             GetBuilder<SplashController>(
// //               id: 'backImage',
// //               builder: (controller) {
// //                 return (controller.showTopImage)
// //                     ? Positioned(
// //                         top: 0,
// //                         right: 0,
// //                         child: FadeTransition(
// //                             opacity: controller.fadeAnimation,
// //                             child: topTriangle()),
// //                       )
// //                     : Container();
// //               },
// //             ),
// //             AnimatedBuilder(
// //               animation: controller.logoController,
// //               builder: (_, child) {
// //                 return SlideTransition(
// //                   position: controller.logoPositionAnimation,
// //                   child: Transform.scale(
// //                     scale: controller.logoScaleAnimation.value,
// //                     child: child,
// //                   ),
// //                 );
// //               },
// //               child: Image.asset(AppAssets.appIcon, width: 70, height: 70),
// //             ),
// //             // Logo scale animation
// //             Align(
// //               alignment: Alignment.topCenter,
// //               child: Column(
// //                 children: [
// //                   SizedBox(height: 32.h,),
// //
// //                   /// Content with fad animation
// //                   GetBuilder<SplashController>(
// //                     id: 'content',
// //                     builder: (controller) {
// //                       return (controller.showFinalContent)
// //                           ? Align(
// //                               alignment: Alignment.topCenter,
// //                               child: FadeTransition(
// //                                 opacity: controller.fadeAnimation,
// //                                 child: Padding(
// //                                   padding: EdgeInsets.symmetric(horizontal: 14.w),
// //                                   child: Column(
// //                                     mainAxisSize: MainAxisSize.min,
// //                                     children: [
// //                                       CustomText(
// //                                         L10Helper.of(context).welcomeToMapClub,
// //                                         fontSize: 14.sp,
// //                                         fontWeight: FontWeight.w700,
// //                                       ),
// //                                       const SizedBox(height: 90),
// //                                       CustomButton(
// //                                         text: L10Helper.of(context).login,
// //                                         onPressed: () {
// //                                           Get.to(() => const LoginScreen());
// //                                         },
// //                                       ),
// //                                       const SizedBox(
// //                                         height: 20,
// //                                       ),
// //                                       CustomButton(
// //                                         text: L10Helper.of(context).signUp,
// //                                         onPressed: () {
// //                                           Get.to(() => const LoginScreen());
// //                                           Get.to(() => const SignupScreen());
// //                                         },
// //                                         color: AppColors.whiteColor,
// //                                         isBorder: true,
// //                                         textColor: context.theme.primaryColor,
// //                                       ),
// //                                       const SizedBox(height: 20),
// //
// //                                     ],
// //                                   ),
// //                                 ),
// //                               ),
// //                             )
// //                           : Container();
// //                     },
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// ///
//
//
// class SplashScreen extends StatelessWidget {
//   SplashScreen({super.key});
//   SelectCountryController selectController = Get.put(SelectCountryController());
//
//   final SplashController controller = Get.put(SplashController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.whiteColor,
//       body: SafeArea(
//         child: GetBuilder<SplashController>(
//           builder: (controller) {
//             return Stack(
//               children: [
//                 /// Corner icons (stage 1 & 2 only)
//                 if (!controller.showStage3) ...[
//                   topTriangle(),
//                   bottomTriangle(),
//                 ],
//
//                 /// Center red logo (stage 1 & 2)
//                // if (!controller.showStage3)
//
//
//
//
//
//                 /// Background pattern fade-in (stage 3)
//                 if (controller.showStage3)
//                   Center(
//                     child: AnimatedBuilder(
//                       animation: controller.backgroundOpacity,
//                       builder: (context, child) {
//                         return FadeTransition(
//                           opacity: controller.backgroundOpacity,
//                           child: Image.asset(AppAssets.loginBgPattern,fit: BoxFit.fitHeight,height: Get.height*0.9,),
//                         );
//                       },
//                     ),
//                   ),
//
//                 Center(
//                   child: AnimatedBuilder(
//                     animation: controller.stageController,
//                     builder: (_, __) {
//                       return FadeTransition(
//                         opacity: controller.logoOpacity,
//                         child: Transform.scale(
//                           scale: controller.logoScale.value,
//                           child: Image.asset(AppAssets.logoWithBg, width: 140),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/splash_screen/controller/splash_controller.dart';
import 'package:map_club_new/utiles/colors.dart';

import '../../utiles/assets.dart';
import '../../widgets/Common_widget.dart';

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {

  SplashController controller =Get.put(SplashController());



  Widget _buildLogo() {
    return AnimatedBuilder(
      animation: controller.controller,
      builder: (context, child) {
        final isFront = controller.rotationAnim.value < pi / 2;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(controller.rotationAnim.value)
            ..scale(controller.scaleAnim.value),
          child: isFront
              ? _logoImage()
              : Transform(
            alignment: Alignment.center,
            transform: Matrix4.rotationY(pi),
            child: _logoImage(),
          ),
        );
      },
    );
  }

  Widget _logoImage() {
    return Container(
     //
      // color: AppColors.whiteColor,
      height: 120,
      width: 120,
      child: Image.asset(AppAssets.appLogoBg, fit: BoxFit.contain),
    );
  }



  Widget fullBackground() {
    return FadeTransition(
      opacity: controller.bgFadeController,
      child: Image.asset(
        AppAssets.loginBgPattern, // Full pattern background
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GetBuilder<SplashController>(
        id:'showCorner',
        builder: (controller) {
          return Stack(
            children: [
              fullBackground(),
              if (controller.showCorners) topTriangle(),
              if (controller.showCorners) bottomTriangle(),
              Center(child: _buildLogo()),
            ],
          );
        }
      ),
    );
  }
}




