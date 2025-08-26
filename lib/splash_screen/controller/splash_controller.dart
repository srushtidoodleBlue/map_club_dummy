import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/const/local_storage_constant.dart';
import 'package:map_club_new/main.dart';
import 'package:map_club_new/presentation/account/controller/account_controller.dart';
import 'package:map_club_new/presentation/dashboard/view/dash_board_screen.dart';
import 'package:map_club_new/presentation/login/view/login_screen.dart';
import 'package:map_club_new/presentation/onboarding/view/on_boarding_screen.dart';

import '../../common_controller/select_country_controller.dart';


class SplashController extends GetxController with GetTickerProviderStateMixin {
  SelectCountryController countryController = Get.put(SelectCountryController(),);
  AccountController accountController = Get.put(AccountController());
  late AnimationController controller;
  late Animation<double> rotationAnim;
  late Animation<double> scaleAnim;
  late AnimationController bgFadeController;

  bool showCorners = true;

  @override
  Future<void> onInit() async {
    super.onInit();

    controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    bgFadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    rotationAnim = Tween<double>(begin: 0, end: pi).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeInOut),
      ),
    );

    scaleAnim = Tween<double>(begin: 1.5, end: 0.45).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.5, 0.8, curve: Curves.easeOutBack),
      ),
    );

    controller.forward();

    // Step 1: Fade in full background image
    Future.delayed(const Duration(milliseconds: 2400), () {
      bgFadeController.forward();
      // Step 2: Hide top/bottom figures after background appears
      // setState(() {
      showCorners = false;
      update(['showCorner']);
      // });
    });
    Future.delayed(const Duration(milliseconds: 3500), () {
      Get.offAll(
        () => (localStorage.read(LocalStorageConstant.isLogin) == null)
            ? OnBoardingScreen()
            : DashBoardScreen(),
      );
    });

    if (localStorage.read(LocalStorageConstant.token) == null) {
      print('in if..........');
      await generateToken();
    } else {
      print('in else...........');
      countryController.getCountryList(Get.context!);
    }


  }

  @override
  void dispose() {
    // _controller.dispose();
    // _bgFadeController.dispose();
    super.dispose();
  }

  generateToken() async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.guestToken,
      context: Get.context!,
      queryParams: {
        'Accept': "application/json, text/plain, */*",
        'Accept-Language': "in-ID",
        "Client-Timestamp": timestamp,
        "Origin": "https://www.mapclub.com",
        "Referer": "https://www.mapclub.com/",
      },
    );
    localStorage.write(
      LocalStorageConstant.token,
      response['data'][0]['accessToken'],
    );
     countryController.getCountryList(Get.context!);

  }
}
