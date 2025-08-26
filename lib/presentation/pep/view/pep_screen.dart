import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/dashboard/controller/dashboard_controller.dart';
import 'package:map_club_new/presentation/home/model/category_model.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';
import 'package:sizer/sizer.dart';
import '../../cart/view/cart_screen.dart';
import '../../category/view/category_bottom_sheet.dart';
import '../../wishlist/view/wishlist_screen.dart';
import '../controller/search_controller.dart';

class PEPScreen extends StatefulWidget {
final CategoryData? category;
final CategoryData? subCategory;
final CategoryData? categoryData;
  PEPScreen({super.key,this.category,this.subCategory,this.categoryData});

  @override
  State<PEPScreen> createState() => _PEPScreenState();
}

class _PEPScreenState extends State<PEPScreen> {
  PEPController controller = Get.put(PEPController());
  AutoScrollController? scrollController;
  AutoScrollController? scrollControllerSubCat;
  final PageController pageController = PageController();
  DashboardController dashboardController = Get.put(DashboardController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    scrollController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.horizontal,
      suggestedRowHeight: 200,
    );
    scrollControllerSubCat = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.horizontal,
      suggestedRowHeight: 200,
    );
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((_){
      controller.selectedCat=widget.category;
      if(widget.subCategory!=null){
        controller.selectedSubCat=widget.subCategory!;

      }
      controller.update(['subCategory']);
      controller.update(['categories']);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (val, v) {},
        child: Container(
          child: Stack(
            children: [
              PageView.builder(
                controller: pageController,
                itemCount: 4,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return Stack(
                    children: [
                      Image.asset(
                        "assets/static/img_search.jpg",
                        height: Get.height,
                        width: Get.width,
                        fit: BoxFit.fill,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.blackColor.withAlpha(100),
                              AppColors.blackColor.withAlpha(300),
                              // Colors.black.withOpacity(0.3),
                              // Colors.black.withOpacity(0.9),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 00,
                        left: 0,
                        right: 0,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(0),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(
                              sigmaX: 5.0,
                              sigmaY: 5.0,
                            ),
                            child: Container(
                              height: 365,
                              width: Get.width,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withAlpha(10),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 16,
                                  right: 16,
                                  left: 16,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      "Hoka",
                                      fontSize: 15.sp,
                                      color: AppColors.whiteColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    SizedBox(height: 2),
                                    CustomText(
                                      "Hoka Mafate X Men's Running Shoes - Zest / Mountain Fog",
                                      color: AppColors.whiteColor,
                                      fontSize: 13.sp,
                                      maxLines: 3,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    SizedBox(height: 2),
                                    CustomText(
                                      "Rp260.000",
                                      fontSize: 21.sp,
                                      color: AppColors.whiteColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(height: 25),
                                    CustomButton(
                                      width: 107,
                                      text: L10Helper.of(context).shopNow,
                                      isBorder: true,
                                      borderColor: AppColors.themeColor,
                                      fontSize: 14,
                                      textColor: AppColors.themeColor,
                                      color: AppColors.whiteColor,
                                      fontWeight: FontWeight.w500,
                                      onPressed: () {},
                                    ),

                                    SizedBox(height: 70),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              SafeArea(
                child: SizedBox(
                  height: Get.height,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                          children: [
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      AppAssets.mapClub,
                                      color: AppColors.whiteColor,
                                      height: 25,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Get.to(() => const WishListScreen());
                                      },
                                      child: Image.asset(
                                        AppAssets.scanner,
                                        height: 25,
                                        color: AppColors.whiteColor,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    GestureDetector(
                                      onTap: () {
                                        Get.to(() => const CartScreen());
                                      },
                                      child: Image.asset(
                                        AppAssets.cart,
                                        height: 25,
                                        color: AppColors.whiteColor,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Image.asset(
                                      AppAssets.location,
                                      height: 25,
                                      color: AppColors.whiteColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 50),
                            SizedBox(
                              height: 33,
                              child: ListView.separated(
                                controller: scrollController,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return AutoScrollTag(
                                    key: ValueKey(index),
                                    controller: scrollController!,
                                    index: index,
                                    child: InkWell(
                                      hoverColor: AppColors.transparentColor,
                                      focusColor: AppColors.transparentColor,
                                      highlightColor:
                                          AppColors.transparentColor,
                                      splashColor: AppColors.transparentColor,
                                      onTap: () {
                                        controller.selectedCat = widget.categoryData!.children[index];
                                        controller.selectedSubCat = controller.selectedCat!.children.first;
                                        scrollController!.scrollToIndex(
                                          index,
                                          preferPosition:
                                              AutoScrollPosition.middle,
                                        );
                                        scrollControllerSubCat!.scrollToIndex(
                                          0,
                                          preferPosition:
                                          AutoScrollPosition.middle,
                                        );

                                        controller.update(['categories']);
                                        controller.update(['subCategory']);
                                      },
                                      child: GetBuilder<PEPController>(
                                        id: "categories",
                                        builder: (context) {
                                          return Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            constraints: BoxConstraints(
                                              minWidth: 80,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color:
                                                  controller.selectedCat ==
                                                      widget.categoryData!.children[index]
                                                  ? AppColors.whiteColor
                                                        .withAlpha(60)
                                                  : AppColors.transparentColor,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                CustomText(
                                                  widget.categoryData!.children[index].name,
                                                  fontSize: 12.sp,
                                                  textAlign: TextAlign.center,
                                                  color: AppColors.whiteColor,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) {
                                  return SizedBox(width: 10);
                                },
                                itemCount: widget.categoryData!.children.length,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 13,bottom: 7),
                        child: InkWell(
                          onTap: (){
                            Get.back();
                          },
                          child: RippleAnimation(
                            color: AppColors.whiteColor,
                            delay: const Duration(seconds: 1),
                            repeat: true,
                            minRadius: 10,
                            maxRadius:20,
                            ripplesCount: 4,
                            duration: const Duration(seconds:3),
                            child: Container(
                              height: 48,
                              width: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF000000).withOpacity(0.2),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Image.asset(AppAssets.categories,height: 24,),
                              ),

                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 35),
                    GetBuilder<PEPController>(
                      id:'categories',
                      builder: (controller) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: SizedBox(
                            height: 30,
                            child: ListView.separated(
                              controller: scrollControllerSubCat,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return AutoScrollTag(
                                  key: ValueKey(index),
                                  controller: scrollControllerSubCat!,
                                  index: index,
                                  child: InkWell(
                                    splashColor: AppColors.transparentColor,
                                    highlightColor: AppColors.transparentColor,
                                    hoverColor: AppColors.transparentColor,
                                    onTap: () {
                                      controller.selectedSubCat = controller.selectedCat!.children[index];
                                      scrollControllerSubCat!.scrollToIndex(
                                        index,
                                        preferPosition: AutoScrollPosition.middle,
                                      );
                                      controller.update(['subCategory']);
                                    },
                                    child: GetBuilder<PEPController>(
                                      id: 'subCategory',
                                      builder: (controller) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                          constraints: BoxConstraints(
                                            minWidth:
                                                (controller.selectedSubCat == controller.selectedCat!.children[index])
                                                ? 70
                                                : 70,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.transparentColor,
                                            borderRadius: BorderRadius.circular(20),
                                            border: Border.all(
                                              color:
                                                  (controller.selectedSubCat ==
                                                      controller.selectedCat!.children[index])
                                                  ? AppColors.whiteColor
                                                  : AppColors.transparentColor,
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: CustomText(
                                            controller.selectedCat!.children[index].name,
                                            color: AppColors.whiteColor,
                                            fontSize: 13,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (BuildContext context, int index) {
                                return SizedBox(width: 0);
                              },
                              itemCount: controller.selectedCat!.children.length,
                            ),
                          ),
                        );
                      }
                    ),
                    SizedBox(height: 30),
                    Container(
                      height: (Platform.isIOS)?80:70,
                      width: Get.width,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withAlpha(10),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding:  EdgeInsets.only(bottom:  (Platform.isIOS)?20:10,left:  (Platform.isIOS)?10:0,right:  (Platform.isIOS)?10:0),
                          child: Container(
                            height: 60,
                            decoration: BoxDecoration(
                              color: AppColors.transparentColor,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildNavItem(
                                    image: AppAssets.home,
                                    name: "Home",
                                    index: 0,
                                  ),
                                  SizedBox(width: 5),
                                  _buildNavItem(
                                    image: AppAssets.category,
                                    name: "Categories",
                                    index: 1,
                                  ),
                                  SizedBox(width: 5),
                                  GestureDetector(
                                    onTap: () {},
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

                                  _buildNavItem(
                                    image: AppAssets.loyalty,
                                    name: "Loyalty",
                                    index: 2,
                                  ),
                                  SizedBox(width: 5),

                                  _buildNavItem(
                                    image: AppAssets.profile,
                                    name: "Profile",
                                    index: 3,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Positioned(
              //   bottom: 0,
              //   left: 0,
              //   right: 0,
              //   child: ClipRRect(
              //     borderRadius: BorderRadius.circular(0),
              //     child: BackdropFilter(
              //       filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
              //       child: Container(
              //         height: 70,
              //         width: Get.width,
              //         decoration: BoxDecoration(
              //           gradient: LinearGradient(
              //             begin: Alignment.topCenter,
              //             end: Alignment.bottomCenter,
              //             colors: [
              //               Colors.transparent,
              //               Colors.black.withAlpha(10),
              //             ],
              //           ),
              //           borderRadius: BorderRadius.circular(24),
              //         ),
              //         child: Expanded(
              //           child: Align(
              //             alignment: Alignment.bottomCenter,
              //             child: Padding(
              //               padding: const EdgeInsets.only(bottom: 10),
              //               child: Container(
              //                 height: 60,
              //                 decoration: BoxDecoration(
              //                   color: AppColors.transparentColor,
              //                 ),
              //                 child: Padding(
              //                   padding: const EdgeInsets.only(top: 5),
              //                   child: Row(
              //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                     children: [
              //                       _buildNavItem(
              //                         image: AppAssets.home,
              //                         name: "Home",
              //                         index: 0,
              //                       ),
              //                       SizedBox(width: 5),
              //                       _buildNavItem(
              //                         image: AppAssets.category,
              //                         name: "Categories",
              //                         index: 1,
              //                       ),
              //                       SizedBox(width: 5),
              //                       GestureDetector(
              //                         onTap: () {},
              //                         child: Container(
              //                           width: 60,
              //                           height: 60,
              //                           decoration: BoxDecoration(
              //                             color: AppColors.themeColor,
              //                             shape: BoxShape.circle,
              //                           ),
              //                           child: Padding(
              //                             padding: const EdgeInsets.all(10),
              //                             child: Center(
              //                               child: Image.asset(
              //                                 AppAssets.search,
              //                                 height: 22,
              //                                 color: AppColors.whiteColor,
              //                               ),
              //                             ),
              //                           ),
              //                         ),
              //                       ),
              //                       SizedBox(width: 5),
              //
              //                       _buildNavItem(
              //                         image: AppAssets.loyalty,
              //                         name: "Loyalty",
              //                         index: 2,
              //                       ),
              //                       SizedBox(width: 5),
              //
              //                       _buildNavItem(
              //                         image: AppAssets.profile,
              //                         name: "Profile",
              //                         index: 3,
              //                       ),
              //                     ],
              //                   ),
              //                 ),
              //               ),
              //             ),
              //           ),
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({String? image, String? name, int? index}) {
    return InkWell(
      hoverColor: AppColors.transparentColor,
      splashColor: AppColors.transparentColor,
      highlightColor: AppColors.transparentColor,
      focusColor: AppColors.transparentColor,
      onTap: () {
        dashboardController.selectedIndex = index!;
        dashboardController.update(['ChangeIndex']);
        Get.back();
        if (index == 1) {
          Get.bottomSheet(categoryBottomSheet(context), isScrollControlled: true).then(
            (val) {
              index = 0;
              controller.update(['ChangeIndex']);
            },
          );
        }
      },
      child: SizedBox(
        width: 60,
        height: 60,
        //color: Colors.amber,
        child: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            children: [
              Image.asset(
                image!,
                height: 22,
                color: Color(0xFFAFAFAF),
                width: 22,
              ),
              const SizedBox(height: 4),
              CustomText(
                name!,
                fontSize: 10,
                color: Color(0xFFAFAFAF),
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
