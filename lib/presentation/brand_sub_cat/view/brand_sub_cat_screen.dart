import 'dart:ui';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../const/app_constant.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/common_widget.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../controller/brand_sub_cat_controller.dart';

class BrandSubCatScreen extends StatefulWidget {
  String? subCat;

  BrandSubCatScreen({super.key, this.subCat});

  @override
  State<BrandSubCatScreen> createState() => _BrandSubCatScreenState();
}

class _BrandSubCatScreenState extends State<BrandSubCatScreen>
    with TickerProviderStateMixin {
  BrandSubCatController controller = Get.put(BrandSubCatController());
  late TabController _tabController;
  late PageController _pageController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pageController = PageController();

    _tabController = TabController(length: 4, vsync: this)
      ..addListener(() {
        if (_tabController.indexIsChanging) {
          print('dgshgsh');
          _pageController.animateToPage(
            _tabController.index,
            duration: const Duration(milliseconds: 150), // faster animation
            curve: Curves.easeInOut,
          );
        }
      });

    _pageController.addListener(() {
      controller.update(['tabChange']);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(isLike: true, isCart: true, title: widget.subCat),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: Get.width,
                  height: 430,

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Stack(
                      clipBehavior: Clip.none,
                      fit: StackFit.passthrough,
                      children: [
                        Image.asset(
                          "assets/static/img_sports.png",
                          height: 400,
                          width: Get.width,
                          fit: BoxFit.cover,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Transform.translate(
                            offset: const Offset(-135, 1),
                            // Shift oval left so half is off-screen
                            child: SizedBox(
                              width: 370, // Control size of oval
                              height: 460, // Match container height
                              child: ClipOval(
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 6,
                                    sigmaY: 6,
                                  ),
                                  child: Container(
                                    color: Colors.white.withOpacity(0.1),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 14),
                            width: 200,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: 60),

                                CustomText(
                                  "NEW LAUNCH OFFER",
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.whiteColor,
                                ),
                                SizedBox(height: 14),
                                CustomText(
                                  "GET 20% OFF",
                                  maxLines: 2,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.whiteColor,
                                ),
                                SizedBox(height: 14),
                                CustomButton(
                                  text: L10Helper.of(context).shopNow,
                                  onPressed: () {},
                                  width: 130,
                                  color: AppColors.whiteColor,
                                  borderColor: AppColors.themeColor,
                                  isBorder: true,
                                  textColor: AppColors.themeColor,
                                ),
                                SizedBox(height: 14),
                                CustomText(
                                  L10Helper.of(context).tCApply,
                                  fontSize: 10,
                                  color: AppColors.whiteColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "assets/static/img_this_week_banner.png",
                    width: Get.width,
                    height: Get.width + 10,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "assets/static/img_scrore_big_banner.png",
                    width: Get.width,
                    height: Get.width + 60,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 15),
                titleAndViewAll(
                  title: L10Helper.of(context).searchByCat,
                  function: () {},
                  isSubTitle: false,
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: (((Get.width - 20) / 2) - 30),
                    // mainAxisExtent: (Get.width - 20) / 2
                  ),
                  itemBuilder: (context, index) {
                    return categoryCard2(
                      name: controller.categoryList[index]['name'],
                      img: controller.categoryList[index]['img'],
                      function: () {
                        Get.to(
                          () => BrandSubCatScreen(
                            subCat: controller.categoryList[index]['name'],
                          ),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 26),
                titleAndViewAll(
                  title: L10Helper.of(context).bestsellers,
                  isSubTitle: true,
                  function: () {},
                ),
                SizedBox(height: 12),
                SizedBox(
                  height: 337,
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: 5,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return productCard(index, 5);
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(width: 12);
                    },
                  ),
                ),
                const SizedBox(height: 26),
                titleAndViewAll(
                  title: L10Helper.of(context).dailyDeals,
                  isSubTitle: false,
                ),
                SizedBox(height: 10),
                GetBuilder<BrandSubCatController>(
                  id:"tabChange",
                  builder: (controller) {
                    return Container(
                      height: 45,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: GestureDetector(

                              onTap: (){
                                _pageController.animateToPage(
                                  0,
                                  duration: const Duration(milliseconds: 150), // faster animation
                                  curve: Curves.easeInOut,
                                );
                                controller.update(['tabChange']);
                                },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: _tabController.index == 0
                                          ? AppColors.themeColor
                                          : AppColors.dividerColor,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: CustomText(
                                    L10Helper.of(context).all,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: GestureDetector(
                              onTap: (){
                                _pageController.animateToPage(
                                  1,
                                  duration: const Duration(milliseconds: 150), // faster animation
                                  curve: Curves.easeInOut,
                                );
                                controller.update(['tabChange']);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: _tabController.index == 1
                                          ? AppColors.themeColor
                                          : AppColors.dividerColor,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: CustomText(
                                    L10Helper.of(context).bankPartners,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: GestureDetector(
                              onTap: (){
                                _pageController.animateToPage(
                                  2,
                                  duration: const Duration(milliseconds: 150), // faster animation
                                  curve: Curves.easeInOut,
                                );
                                controller.update(['tabChange']);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: _tabController.index == 2
                                          ? AppColors.themeColor
                                          : AppColors.dividerColor,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: CustomText(
                                    L10Helper.of(context).online,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: GestureDetector(
                              onTap: (){
                                _pageController.animateToPage(
                                  3,
                                  duration: const Duration(milliseconds: 150), // faster animation
                                  curve: Curves.easeInOut,
                                );
                                controller.update(['tabChange']);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: _tabController.index == 3
                                          ? AppColors.themeColor
                                          : AppColors.dividerColor,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: CustomText(
                                    L10Helper.of(context).inStore,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                // TabBar(
                //   padding: EdgeInsets.zero,
                //
                //   isScrollable: true,
                //
                //   unselectedLabelColor: AppColors.hintColor,
                //   dividerHeight: 1,
                //   dividerColor: AppColors.dividerColor,
                //   indicatorAnimation: TabIndicatorAnimation.linear,
                //   tabAlignment: TabAlignment.start,
                //   labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                //   indicatorSize: TabBarIndicatorSize.label,
                //   indicatorPadding: EdgeInsets.zero,
                //   labelStyle: const TextStyle(
                //     fontSize: 14,
                //     fontFamily: AppConstant.dmSans,
                //   ),
                //   controller: _tabController,
                //   tabs: [
                //     tabs(name: L10Helper.of(context).all),
                //     tabs(name: L10Helper.of(context).bankPartners),
                //     tabs(name: L10Helper.of(context).online),
                //     tabs(name: L10Helper.of(context).inStore),
                //   ],
                // ),
                const SizedBox(height: 5),
                GetBuilder<BrandSubCatController>(
                  id: 'tabChange',
                  builder: (controller) {
                    return SizedBox(
                      height: _tabController.index == 0
                          ? 85
                          : (_tabController.index == 1)
                          ? 395
                          : (_tabController.index == 2)
                          ? 175
                          : 50,
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (index) => _tabController.index = index,
                        children: [
                          Container(),
                          Container(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 395,
                                    child: Column(
                                      children: [
                                        CarouselSlider.builder(
                                          itemCount: 6,
                                          itemBuilder:
                                              (
                                                BuildContext context,
                                                int itemIndex,
                                                int pageViewIndex,
                                              ) => SizedBox(
                                                height: 370,
                                                width: Get.width,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          top: 12,
                                                          left: 5,
                                                          right: 5,
                                                        ),
                                                    child: Image.asset(
                                                      "assets/images/img_doscount_banner.png",
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                // CustomCachedNetwork(
                                                //   imageUrl: "https://img.freepik.com/premium-vector/black-"
                                                //       "friday-online-shopping-banner-online-"
                                                //       "shopping-mobile-phone-website-banner_42705-121.jpg",
                                                //   boxFit: BoxFit.fill,
                                                // ),
                                              ),
                                          options: CarouselOptions(
                                            height: 370,
                                            aspectRatio: 1,
                                            viewportFraction: 1,
                                            enlargeCenterPage: true,
                                            autoPlay: true,
                                            onPageChanged: (index, v) {
                                              controller.currentSliderIndex =
                                                  index;
                                              controller.update([
                                                'carousalIndex',
                                              ]);
                                            },
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.bottomCenter,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              bottom: 0,
                                              top: 12,
                                            ),
                                            child: GetBuilder<BrandSubCatController>(
                                              id: "carousalIndex",
                                              builder: (controller) {
                                                return Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: List.generate(6, (
                                                    index,
                                                  ) {
                                                    return AnimatedContainer(
                                                      duration: const Duration(
                                                        milliseconds: 300,
                                                      ),
                                                      curve: Curves.easeInOut,
                                                      margin:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 4.0,
                                                          ),
                                                      height: 8,
                                                      width: 8,
                                                      // Wider when active
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                          color:
                                                              (controller
                                                                      .currentSliderIndex ==
                                                                  index)
                                                              ? AppColors
                                                                    .transparentColor
                                                              : AppColors
                                                                    .hintColor,
                                                          width: 0.5,
                                                        ),
                                                        color:
                                                            controller
                                                                    .currentSliderIndex ==
                                                                index
                                                            ? context
                                                                  .theme
                                                                  .primaryColor
                                                            : AppColors
                                                                  .lightRedColor,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              5,
                                                            ),
                                                      ),
                                                    );
                                                  }),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(),
                          Container(),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 15),
                Container(
                  height: 148,
                  width: Get.width,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF721212), Color(0xFFE33B4F)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        L10Helper.of(context).mapClubExclusive,
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: AppColors.whiteColor,
                      ),
                      SizedBox(height: 12),
                      CustomButton(
                        width: 190,
                        text: L10Helper.of(context).knowMore,
                        color: AppColors.whiteColor,
                        textColor: AppColors.themeColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                titleAndViewAll(
                  title: L10Helper.of(context).featuredBands,
                  isSubTitle: false,
                ),
                const SizedBox(height: 15),
                const ClipRRect(),
                Image.asset("assets/static/img_puma_banner.png"),
                const SizedBox(height: 16),
                SizedBox(height: 16),
                Image.asset("assets/static/img_banner_pink.png"),
                SizedBox(height: 16),
                Image.asset("assets/static/img_banner_peach.png"),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget productCard(int index, int length) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 10,
        top: 5,
        left: index == 0 ? 5 : 0,
        right: length - index == 0 ? 5 : 0,
      ),
      child: GestureDetector(
        onTap: () {
          Get.to(() => ProductDetailScreen());
        },
        child: Container(
          width: 183,
          height: 236,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor.withOpacity(0.55),
                  offset: Offset(0, 3),
                  blurRadius: 3,
                  spreadRadius: 2,
                ),
              ],
              borderRadius: BorderRadius.circular(15),
              color: AppColors.whiteColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 140,
                  child: Stack(
                    children: [
                      Container(
                        height: 142,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                          color: AppColors.plpBg,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Image.asset(
                                controller.productList[index]['image'],
                                height: 100,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Container(
                          width: 126,
                          decoration: const BoxDecoration(
                            color: AppColors.lightRedColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(3.5),
                              topRight: Radius.circular(3.5),
                              bottomRight: Radius.circular(3.5),
                              bottomLeft: Radius.circular(6),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            //  horizontal: 10,
                            vertical: 7,
                          ),
                          child: CustomText(
                            controller.productList[index]['labelText'],
                            textAlign: TextAlign.center,
                            color: context.theme.primaryColor,
                            fontSize: 8,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 5, bottom: 15),
                          child: GestureDetector(
                            onTap: () {
                              PDPPopUP.openBottomSheet(context);
                            },
                            child: Container(
                              height: 28,
                              width: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF000000).withOpacity(0.03),
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.add,
                                size: 19,
                                color: context.theme.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            controller.productList[index]['title'],
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Image.asset(AppAssets.like, height: 19),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              controller.productList[index]['subTitle'],
                              maxLines: 2,
                              fontWeight: FontWeight.w300,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Image.asset(
                            AppAssets.rate,
                            height: 14,
                            color: AppColors.ratingColor,
                          ),
                          const SizedBox(width: 5),
                          CustomText(
                            "${controller.productList[index]['rating']} | ",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            "${controller.productList[index]['sold']} items sold",
                            fontSize: 12,
                            color: AppColors.blueColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      exclusivePrice(),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          CustomText(
                            "Rp" + controller.productList[index]['price'],
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 0,
                            ),
                            decoration: BoxDecoration(
                              color: context.theme.primaryColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: CustomText(
                              "${controller.productList[index]['discount']}%",
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ],
                      ),
                      CustomText(
                        "Rp" + controller.productList[index]['price'],
                        textDecoration: TextDecoration.lineThrough,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: const Color(0xFF8B8989),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Container(
                    height: 20,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.blackColor),
                            color: controller.colors[index],
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(width: 8);
                      },
                      itemCount: controller.colors.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget tabs({String? name}) {
    return Tab(text: name);
  }
}

// Custom clipper for left half oval
class LeftHalfOvalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, 0);
    path.quadraticBezierTo(size.width, size.height / 2, 0, size.height);
    path.lineTo(0, 0);

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
