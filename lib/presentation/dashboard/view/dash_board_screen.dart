import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/controller/my_ac_controller.dart';
import 'package:map_club_new/presentation/pep/view/pep_screen.dart';
import 'package:map_club_new/presentation/search/view/search_screen.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_bottom_nav_bar.dart';
import '../../account/controller/account_controller.dart';
import '../../account/view/account_screen.dart';
import '../../category/view/category_bottom_sheet.dart';
import '../../home/view/home_screen.dart';
import '../../login/view/login_screen.dart';
import '../../loyalty/view/loyalty_screen.dart';
import '../../wishlist/controller/wishlist_controller.dart';
import '../controller/dashboard_controller.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  DashboardController controller = Get.put(DashboardController());
  WishListController wishListController = Get.put(WishListController());
  AccountController accountController =Get.put(AccountController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.selectedIndex = 0;
    accountController.getProfileData(context);
    controller.getCartCount(context);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      id: 'ChangeIndex',
      builder: (controller) {
        print('index.....${controller.selectedIndex}');
        return Scaffold(
          appBar:(controller.selectedIndex==4)?null: CustomLogoAppBar(),
          bottomNavigationBar: CustomBottomNavBar(
            selectedIndex: controller.selectedIndex,
            onTabSelected: (index) {
              print('index......${index}');
              if (controller.selectedIndex == 1) {
                Get.back();
              }
              controller.selectedIndex = index;
              if (controller.selectedIndex == 1) {
                Get.bottomSheet(
                  categoryBottomSheet(context),
                  isScrollControlled: true,
                ).then((val) {
                  controller.selectedIndex = 0;
                  controller.update(['ChangeIndex']);
                });
              }
              if (index == 4) {
               // Get.to(() => SearchScreen());
              }
              controller.update(['ChangeIndex']);
            },
          ),
          body: (controller.selectedIndex == 0 || controller.selectedIndex == 1)
              ? const HomeScreen()
              : (controller.selectedIndex == 3)
              ? AccountScreen():
          (controller.selectedIndex==4)?SearchScreen():  LoyaltyScreen()

        );
      },
    );
  }
}
