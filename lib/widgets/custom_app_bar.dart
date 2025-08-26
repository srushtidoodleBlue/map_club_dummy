import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/const/local_storage_constant.dart';
import 'package:map_club_new/main.dart';
import 'package:map_club_new/presentation/account/controller/account_controller.dart';
import 'package:map_club_new/presentation/cart/view/cart_screen.dart';
import 'package:map_club_new/presentation/dashboard/controller/dashboard_controller.dart';
import 'package:map_club_new/presentation/login/view/login_screen.dart';
import 'package:map_club_new/presentation/wishlist/view/wishlist_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:sizer/sizer.dart';

import '../presentation/create_map_club_pin/view/create_map_club_pin.dart';
import '../presentation/map_club_pin/view/mapclub_pin_screen.dart';
import '../presentation/point_history/view/point_history_screen.dart';
import '../presentation/redeem_points/view/redeem_points_screen.dart';
import 'custom_button.dart';

class CustomLogoAppBar extends StatelessWidget implements PreferredSizeWidget {
  CustomLogoAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  DashboardController dashboardController = Get.put(DashboardController());
  AccountController accountController = Get.put(AccountController());

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return GetBuilder<DashboardController>(
          id: "changeIndex",
          builder: (controller) {
            return GetBuilder<AccountController>(
              id: 'profile',
              builder: (accountController) {
                return AppBar(
                  backgroundColor: AppColors.whiteColor,
                  leadingWidth: (accountController.dataModel != null)
                      ? 200
                      : 41.w,

                  leading: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child:
                        (dashboardController.selectedIndex == 3 ||
                            dashboardController.selectedIndex == 0)
                        ? (accountController.dataModel != null)
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                    top: 10,
                                    left: 5,
                                  ),
                                  child: CustomText(
                                    "${L10Helper.of(context).hi}${accountController.dataModel!.data.first.firstName}",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 6.w,
                                  ),
                                )
                              : Image.asset(
                                  AppAssets.mapClub,
                                  width: 12.w,
                                  height: 60,
                                )
                        : (dashboardController.selectedIndex == 2)
                        ? Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: CustomText(
                              L10Helper.of(context).loyalty,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          )
                        : Image.asset(
                            AppAssets.mapClub,
                            width: 12.w,
                            height: 60,
                          ),
                  ),
                  actions: [
                    GestureDetector(
                      onTap: () {
                        openBardCodeSheet(context);
                      },
                      child: Image.asset(AppAssets.scanner, height: 25),
                    ),
                    const SizedBox(width: 10),
                    cartCount(),
                    Visibility(
                      visible:
                          localStorage.read(LocalStorageConstant.isLogin) ??
                          false,
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => MapClubPinCreateScreen());
                            },
                            child: Image.asset(AppAssets.icnChat, height: 22),
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: (dashboardController.selectedIndex != 2),
                      child: SizedBox(
                        width: dashboardController.selectedIndex == 3 ? 7 : 8,
                      ),
                    ),

                    GetBuilder<DashboardController>(
                      id: "changeIndex",
                      builder: (controller) {
                        return (dashboardController.selectedIndex != 2)
                            ? Image.asset(AppAssets.location, height: 25)
                            : Container();
                      },
                    ),
                    const SizedBox(width: 15),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}

class BackArrowAppBar extends StatelessWidget implements PreferredSizeWidget {
  String? title;
  bool isLike;
  bool isCart;
  bool isUserName;
  bool isScanner;
  double? elevation;
  List<Widget>? action;

  BackArrowAppBar({
    super.key,
    this.title,
    this.action,
    this.isUserName = false,
    this.isScanner = false,
    this.elevation,
    this.isLike = false,
    this.isCart = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  DashboardController dashboardController = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.whiteColor,
      surfaceTintColor: AppColors.whiteColor,
      foregroundColor: AppColors.whiteColor,
      scrolledUnderElevation: elevation ?? 1,

      shadowColor: AppColors.shadowColor,

      actions: [
        const SizedBox(width: 10),

        isScanner
            ? Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () {
                    print('tapp.....');
                    openBardCodeSheet(context);
                  },
                  child: Image.asset(AppAssets.scanner, height: 22),
                ),
              )
            : Container(),
        isLike
            ? Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () {
                    if (localStorage.read(LocalStorageConstant.isLogin)) {
                      Get.to(() => const WishListScreen());
                    } else {
                      Get.to(() => LoginScreen());
                    }
                  },
                  child: Image.asset(AppAssets.like, height: 20),
                ),
              )
            : Container(),
        const SizedBox(width: 0),

        isCart
            ? Padding(
                padding: const EdgeInsets.only(right: 15),
                child: cartCount(),
              )
            : Container(),
        if (action != null) ...action!,
      ],
      elevation: elevation ?? 1,
      title: isUserName
          ? GetBuilder<AccountController>(
              id: 'profile',
              builder: (accountController) {
                return (accountController.dataModel != null)
                    ? Padding(
                        padding: const EdgeInsets.only(top: 10, left: 5),
                        child: CustomText(
                          "${L10Helper.of(context).hi}${accountController.dataModel!.data.first.firstName}",
                          fontWeight: FontWeight.w500,
                          fontSize: 6.w,
                        ),
                      )
                    : Image.asset(AppAssets.mapClub, width: 30.w, height: 100);
              },
            )
          : CustomText(
              title ?? '',
              fontWeight: FontWeight.w500,
              maxLines: 2,
              fontSize: (4.5).w,
            ),
      titleSpacing: 0,
      leading: GestureDetector(
        onTap: () {
          Get.back();
        },
        child: const Icon(
          Icons.arrow_back_rounded,
          size: 20,
          color: AppColors.blackColor,
        ),
      ),
    );
  }
}

openBardCodeSheet(BuildContext context) {
  Get.bottomSheet(
    isScrollControlled: true,
    Container(
      height: 330,
      width: Get.width,
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(
                    Icons.close_sharp,
                    size: 20,
                    color: Color(0xFF434343),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 25),
          Container(
            height: 200,
            width: Get.width,
            child: Stack(
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadowColor,
                        blurRadius: 2,
                        offset: Offset(0, 2),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Opacity(
                    opacity: 0.55,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                      ),
                      child: Image.asset(
                        "assets/images/img_bottom_figure_bottom.png",
                        height: 134,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Opacity(
                    opacity: 0.7,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(16),
                      ),

                      child: Image.asset(
                        "assets/images/img_top_figure_barcode.png",

                        height: 134,
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: AppColors.transparentColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          SizedBox(height: 15),
                          Image.asset(AppAssets.mapClub, width: 108),
                          SizedBox(height: 25),
                          Image.asset(
                            "assets/static/img_bar_code.png",
                            width: 240,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget cartCount() {
  return GestureDetector(
    onTap: () {
      Get.to(() => const CartScreen());
    },
    child: GetBuilder<DashboardController>(
      id: "cartCount",
      builder: (controller) {
        return Container(
          height: 48,
          width: 29,
          // color: Colors.amberAccent,
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 0),
                  child: Image.asset(AppAssets.cart, height: 25),
                ),
              ),
              Visibility(
                visible: controller.cartCount != 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.themeColor,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: CustomText(
                          controller.cartCount.toString(),
                          fontSize: 10,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
