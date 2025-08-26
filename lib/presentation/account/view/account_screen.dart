import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/main.dart';
import 'package:map_club_new/presentation/about_us/view/about_us_screen.dart';
import 'package:map_club_new/presentation/account/controller/account_controller.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/view/my_ac_detail_screen.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/view/otp_verification_screen.dart';
import 'package:map_club_new/presentation/address_book/view/address_book_screen.dart';
import 'package:map_club_new/presentation/login/view/login_screen.dart';
import 'package:map_club_new/presentation/map_club_online_orders/view/map_club_online_orders.dart';
import 'package:map_club_new/presentation/privacy_policy/view/privacy_policy_screen.dart';
import 'package:map_club_new/presentation/terms_condition/view/terms_condition_screen.dart';
import 'package:map_club_new/presentation/transaction/view/transaction_screen.dart';
import 'package:map_club_new/splash_screen/controller/splash_controller.dart';
import 'package:map_club_new/widgets/confirmation_dialog.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/common_webview.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/custom_toggleswitch.dart';
import '../../map_club_pin/view/mapclub_pin_screen.dart';
import '../../referral_rewards/view/referral_reward_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  SplashController splashController = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/static/img_profile.png",
                  height: 120,
                  width: 120,
                ),
              ),
              SizedBox(height: 8),
              Center(
                child: CustomText(
                  "Tonald Drump",
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  myAc(),
                  SizedBox(height: 16),
                  support(),
                  SizedBox(height: 16),
                  generalSettings(),
                  SizedBox(height: 16),
                  info(),
                  SizedBox(height: 16),
                  Container(
                    height: 60,
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(0),
                      color: AppColors.whiteColor,
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          color: const Color(0xFFEEECEC),
                          spreadRadius: 1,
                          blurRadius: 3,
                        ),
                      ],
                    ),
                    child: commonOptionTile(
                      name: L10Helper.of(context).logOut,
                      function: () {
                        showConfirmationDialog(
                          title: L10Helper.of(context).logOut,
                          onTap2: () {
                            Get.back();
                          },
                          onTap1: () {
                            localStorage.erase();
                            splashController.generateToken();
                            Get.offAll(() => LoginScreen());
                          },
                          subTitle: L10Helper.of(
                            context,
                          ).areYouSureWantToLogout,
                          btn2: L10Helper.of(context).cancel,
                          btn1: L10Helper.of(context).confirm,
                        );
                      },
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

  Widget myAc() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          L10Helper.of(context).myAccount,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: AppColors.whiteColor,
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 1),
                color: const Color(0xFFEEECEC),
                spreadRadius: 1,
                blurRadius: 3,
              ),
            ],
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              dividerColor: Colors.transparent,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: ExpansionTile(
                backgroundColor: AppColors.transparentColor,
                iconColor: AppColors.blackColor,
                tilePadding: EdgeInsets.zero,
                initiallyExpanded: true,
                title: GestureDetector(
                  onTap: () {
                    Get.to(
                      () => MapclubPinScreen(
                        title: L10Helper.of(context).myAcDetail,
                        function: (val) {
                          Get.off(
                            () => OtpVerificationScreen(
                              otpVerification: (val) {
                                Get.off(() => MyAcDetailScreen());
                              },
                              resendOtp: () {},
                            ),
                          );
                        },
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        L10Helper.of(context).myAcDetail,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      CustomText(
                        L10Helper.of(context).requiredPinToOpen,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: Color(0xFF7E7E7E),
                      ),
                    ],
                  ),
                ),
                children: [
                  commonOptionTile(
                    name: L10Helper.of(context).mapclubOnllineOrders,
                    function: () {
                      Get.to(() => MapClubOnlineOrdersScreen());
                      print('dta........');
                    },
                  ),
                  commonOptionTile(
                    name: L10Helper.of(context).allTransaction,
                    function: () {
                      Get.to(() => AllTransactionScreen());
                    },
                  ),
                  commonOptionTile(
                    name: L10Helper.of(context).referralReward,
                    function: () {
                      Get.to(() => ReferralRewardsScreen());
                    },
                  ),
                  commonOptionTile(
                    name: L10Helper.of(context).addressBook,
                    function: () {
                      Get.to(() => AddressBookScreen());
                    },
                  ),
                  commonOptionTile(
                    name: L10Helper.of(context).paymentMethod,
                    function: () {},
                  ),
                ],
                onExpansionChanged: (expanded) {
                  print('expand...............$expanded');
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget support() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          L10Helper.of(context).supports,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: AppColors.whiteColor,
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 1),
                color: const Color(0xFFEEECEC),
                spreadRadius: 1,
                blurRadius: 3,
              ),
            ],
          ),
          child: Column(
            children: [
              commonOptionTile(
                name: L10Helper.of(context).helpCenter,
                function: () {},
              ),
              commonOptionTile(
                name: L10Helper.of(context).faqs,
                function: () {},
              ),
              commonOptionTile(
                name: L10Helper.of(context).chatWithUs,
                function: () {},
              ),
              commonOptionTile(
                name: L10Helper.of(context).sizeGuide,
                function: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget generalSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          L10Helper.of(context).generalSetting,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: AppColors.whiteColor,
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 1),
                color: const Color(0xFFEEECEC),
                spreadRadius: 1,
                blurRadius: 3,
              ),
            ],
          ),
          child: Column(
            children: [
              commonOptionTile(
                name: L10Helper.of(context).notifications,
                function: () {},
              ),
              commonOptionTile(
                name: L10Helper.of(context).pushNotification,
                function: () {},
                isPushNotification: true,
              ),
              commonOptionTile(
                name: L10Helper.of(context).changeLanguage,
                function: () {},
                isLanguage: true,
              ),
              commonOptionTile(
                name: L10Helper.of(context).rateOurApp,
                function: () {},
              ),
              commonOptionTile(
                name: L10Helper.of(context).deleteAc,
                function: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget info() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          L10Helper.of(context).info,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: AppColors.whiteColor,
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 1),
                color: const Color(0xFFEEECEC),
                spreadRadius: 1,
                blurRadius: 3,
              ),
            ],
          ),
          child: Column(
            children: [
              commonOptionTile(
                name: L10Helper.of(context).aboutUs,
                function: () {
                  Get.to(() => CommonWebview(title: L10Helper.of(context).aboutUs,url: APIS.aboutUS,));
                },
              ),
              commonOptionTile(
                name: L10Helper.of(context).termsCondition,
                function: () {
                  Get.to(() => CommonWebview(title: L10Helper.of(context).termsAndConditions,url: APIS.termsCondition,));
                },
              ),
              commonOptionTile(
                name: L10Helper.of(context).privacyPolicy,
                function: () {
                  Get.to(() => CommonWebview(title: L10Helper.of(context).privacyPolicy,url: APIS.privacyPolicy,));
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget commonOptionTile({
    String? name,
    double? radius,
    Function? function,
    bool isPushNotification = false,
    bool isLanguage = false,
  }) {
    return InkWell(
      onTap: () {
        if (function != null) {
          function();
        }
      },
      child: Container(
        height: 60,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(name, fontWeight: FontWeight.w400, fontSize: 16),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Visibility(
                    visible: isPushNotification,
                    child: Transform.scale(
                      scale: 0.75, // 🔽 Shrinks both height & width
                      child: GetBuilder<AccountController>(
                        id: "switch",
                        builder: (controller) {
                          return CustomToggleSwitch(
                            value: isPushNotification,
                            onChanged: (value) {
                              isPushNotification = value;
                              controller.update(['switch']);
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  Visibility(
                    visible: isLanguage,
                    child: CustomText(
                      "English",
                      fontSize: 12,
                      color: AppColors.themeColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Visibility(
                    visible: !isPushNotification,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(width: 8),
                        Image.asset(AppAssets.arrowNext, width: 28),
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
