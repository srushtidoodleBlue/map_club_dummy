import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/filter_menu/controller/filter_menu_controller.dart';
import 'package:map_club_new/presentation/sorting_menu/view/sorting_menu_screen.dart';

import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../const/app_constant.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/Common_widget.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../brand_sub_cat/view/brand_sub_cat_screen.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../controller/brand_detail_controller.dart';

class BrandDetailScreen extends StatefulWidget {
  String? brandName;
  String? img;

  BrandDetailScreen({super.key, this.brandName, this.img});

  @override
  State<BrandDetailScreen> createState() => _BrandDetailScreenState();
}

class _BrandDetailScreenState extends State<BrandDetailScreen> {
  BrandDetailController controller = Get.put(BrandDetailController());
  FilterMenuController filterMenuController = Get.put(FilterMenuController());

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: BackArrowAppBar(title: widget.brandName),
        body: Container(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                const SizedBox(height: 5),
                Center(
                  child: Image.asset(
                    'assets/static/img_planet_sports.png',
                    height: 20.w,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: 180,
                  height: 45,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadowColor.withOpacity(0.3),
                        offset: Offset(0, 0),
                        blurRadius: 2,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        L10Helper.of(context).storeLocator,
                        color: context.theme.primaryColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                      const SizedBox(width: 10),
                      Image.asset(AppAssets.storeLocator, height: 20),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                TabBar(
                  labelColor: context.theme.primaryColor,
                  indicator: UnderlineTabIndicator(
                    borderSide: BorderSide(
                      width: 2,
                      color: context.theme.primaryColor,
                    ),
                    insets: const EdgeInsets.symmetric(horizontal: 0),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  isScrollable: false,
                  unselectedLabelColor: AppColors.hintColor,
                  dividerColor: AppColors.dividerColor,
                  indicatorAnimation: TabIndicatorAnimation.linear,
                  tabAlignment: TabAlignment.center,
                  labelPadding: const EdgeInsets.symmetric(horizontal: 24),
                  dividerHeight: 2,
                  indicatorPadding: EdgeInsets.zero,
                  labelStyle: const TextStyle(
                    fontSize: 12,
                    fontFamily: AppConstant.dmSans,
                  ),
                  tabs: [
                    tabs(name: L10Helper.of(context).overView),
                    tabs(name: L10Helper.of(context).products),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(child: TabBarView(children: [overView(), products()])),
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

  Widget overView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 50.h,
            child: CarouselSlider.builder(
              itemCount: 6,
              itemBuilder:
                  (
                    BuildContext context,
                    int itemIndex,
                    int pageViewIndex,
                  ) => SizedBox(
                    height: 50.h,
                    width: Get.width,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        "assets/static/img_big_sale_banner.png",
                        fit: BoxFit.cover,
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
                height: 60.h,
                aspectRatio: 1,
                viewportFraction: 1,
                enlargeCenterPage: true,
                autoPlay: true,
                onPageChanged: (index, v) {
                  controller.currentSliderIndex = index;
                  controller.update(['carousalIndex']);
                },
              ),
            ),
          ),
          SizedBox(height: 15),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GetBuilder<BrandDetailController>(
                id: "carousalIndex",
                builder: (controller) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(6, (index) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        height: 8,
                        width: 8,
                        // Wider when active
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: (controller.currentSliderIndex == index)
                                ? AppColors.transparentColor
                                : AppColors.hintColor,
                            width: 0.5,
                          ),
                          color: controller.currentSliderIndex == index
                              ? context.theme.primaryColor
                              : AppColors.lightRedColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
          titleAndViewAll(
            title: L10Helper.of(context).searchByCat,
            function: () {},
            isSubTitle: false,
          ),
          const SizedBox(height: 11),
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
                  print('callll');
                  Get.to(
                    () => BrandSubCatScreen(
                      subCat: controller.categoryList[index]['name'],
                    ),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: titleAndViewAll(
              title: L10Helper.of(context).newArrival,
              isSubTitle: false,
              function: () {},
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 338,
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
          const SizedBox(height: 18),
          SizedBox(
            height: 338,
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
          const SizedBox(height: 5),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: shopByBrandSortingView(),
          ),

          /// shop by filterview
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: shopByBrandFilterView(),
          ),

          const SizedBox(height: 5),
          SizedBox(
            height: 338,
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(width: 12);
              },
              shrinkWrap: true,
              itemCount: 5,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return productCard(index, 5);
              },
            ),
          ),
          SizedBox(height: 7),

          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  CustomText(
                    height: 1.2,
                    L10Helper.of(Get.context!).viewAll,
                    fontWeight: FontWeight.w500,
                    color: Get.context!.theme.primaryColor,
                    fontSize: 12,
                    // textDecoration: TextDecoration.underline,
                  ),

                  const SizedBox(height: 1), // space between text and underline
                  Container(
                    height: 0.8,
                    width: 44, // adjust to match text or use dynamic width
                    color: AppColors.themeColor,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          titleAndViewAll(
            title: L10Helper.of(context).searchByGender,
            isSubTitle: false,
            function: () {},
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              categoryCard(
                img: 'assets/static/img_men.png',
                name: L10Helper.of(context).men,
                width: ((Get.width - 40) / 2),
              ),
              categoryCard(
                img: 'assets/static/img_women.png',
                name: L10Helper.of(context).women,
                width: ((Get.width - 40) / 2),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: categoryCard(
              img: 'assets/static/img_child.png',
              name: L10Helper.of(context).kids,
              width: ((Get.width - 40) / 2),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 400,
            width: Get.width,
            child: Stack(
              children: [
                CarouselSlider.builder(
                  itemCount: 6,
                  itemBuilder:
                      (
                        BuildContext context,
                        int itemIndex,
                        int pageViewIndex,
                      ) => SizedBox(
                        height: 400,
                        width: Get.width,
                        child: Stack(
                          children: [
                            Container(
                              height: 400,
                              width: Get.width,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  "assets/static/img_nature.png",
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    ("From Trails to Tranquility, Dressed for Wellness.")
                                        .toUpperCase(),
                                    fontSize: 20,
                                    maxLines: 3,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w900,
                                  ),
                                  const SizedBox(height: 25),
                                  CustomText(
                                    "Embrace Every Moment In Comfort And Style For A Healthier You.",
                                    fontSize: 18,
                                    maxLines: 3,
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  const SizedBox(height: 25),
                                  CustomButton(
                                    text: L10Helper.of(context).shopNow,
                                    onPressed: () {},
                                    width: 130,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  Container(height: 30),
                                ],
                              ),
                            ),
                          ],
                        ),
                        // CustomCachedNetwork(
                        //   imageUrl: "https://img.freepik.com/premium-vector/black-"
                        //       "friday-online-shopping-banner-online-"
                        //       "shopping-mobile-phone-website-banner_42705-121.jpg",
                        //   boxFit: BoxFit.fill,
                        // ),
                      ),
                  options: CarouselOptions(
                    height: 400,
                    aspectRatio: 1,
                    viewportFraction: 1,
                    enlargeCenterPage: true,
                    autoPlay: true,
                    onPageChanged: (index, v) {
                      controller.currentSliderIndex = index;
                      controller.update(['carousalIndex']);
                    },
                  ),
                ),
                Row(
                  children: [
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 50, left: 17),
                        child: GetBuilder<BrandDetailController>(
                          id: "carousalIndex",
                          builder: (controller) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(6, (index) {
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4.0,
                                  ),
                                  height: 9,
                                  width: 9,
                                  // Wider when active
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      width: 0.46,
                                      color:
                                          (controller.currentSliderIndex ==
                                              index)
                                          ? AppColors.transparentColor
                                          : AppColors.hintColor,
                                    ),
                                    color:
                                        controller.currentSliderIndex == index
                                        ? context.theme.primaryColor
                                        : Color(0xFFFBF0F0),
                                    borderRadius: BorderRadius.circular(5),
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
              ],
            ),
          ),
          const SizedBox(height: 24),
          titleAndViewAll(
            title: L10Helper.of(context).bestSellers,
            function: () {},
          ),
          const SizedBox(height: 7),
          SizedBox(
            height: 338,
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
          const SizedBox(height: 14),
          titleAndViewAll(
            title: L10Helper.of(context).recommended,
            isSubTitle: false,
            function: () {},
          ),
          const SizedBox(height: 5),

          SizedBox(
            height: 338,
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
          const SizedBox(height: 12),
          SizedBox(
            height: 338,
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
          const SizedBox(height: 2),
        ],
      ),
    );
  }

  Widget products() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.productList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 337,
                mainAxisSpacing: 0,
                crossAxisSpacing: 0,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Get.to(() =>  ProductDetailScreen());
                  },
                  child: productCard1(index),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
          CustomButton(
            text: L10Helper.of(context).viewMore,
            onPressed: () {},
            color: AppColors.whiteColor,
            textColor: AppColors.themeColor,
            borderColor: AppColors.themeColor,
            isBorder: true,
          ),
          SizedBox(height: 32),
          titleAndViewAll(
            title: L10Helper.of(context).youMayAlsoLike,
            isSubTitle: false,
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
                return Container(height: 285, child: productCard(index, 5));
              },
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(width: 12);
              },
            ),
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }

  Widget shopByBrandFilterView() {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          Container(
            width: 113,
            padding: const EdgeInsets.only(left: 12, right: 12),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              border: Border.all(color: AppColors.lightBorderColorColor),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: TextField(
                style: TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  suffixIconConstraints: BoxConstraints(minWidth: 10),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Image.asset(
                      AppAssets.search,
                      color: AppColors.borderColor,
                      height: 12,
                      width: 20,
                    ),
                  ),
                  contentPadding: EdgeInsets.only(bottom: 0, top: 0),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  hintText: L10Helper.of(context).search,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColors.hintColor,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 8),
          VerticalDivider(
            width: 1,
            color: AppColors.blackColor,
            indent: 3,
            endIndent: 3,
          ),
          SizedBox(width: 8),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(width: 8);
              },
              itemCount: controller.brandName.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GetBuilder<BrandDetailController>(
                  id: 'selectBrand',
                  builder: (controller) {
                    return GestureDetector(
                      onTap: () {
                        print('tapped......');
                        controller.selectedBrandNam =
                            controller.brandName[index];
                        controller.update(['selectBrand']);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          border: Border.all(
                            color:
                                (controller.selectedBrandNam ==
                                    controller.brandName[index])
                                ? context.theme.primaryColor
                                : AppColors.lightBorderColorColor,
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              controller.brandName[index]['image'],
                              height: 20,
                            ),
                            Center(
                              child: CustomText(
                                controller.brandName[index]['name'],
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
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

  Widget productCard1(int index) {
    print('index/........ $index ==== ${(index % 2)}');
    return Padding(
      padding: EdgeInsets.only(
        left: index % 2 == 0 ? 0 : 5,
        right: index % 2 == 0 ? 5 : 0,
        bottom: 15,
      ),
      child: GestureDetector(
        onTap: () {
          Get.to(() => ProductDetailScreen());
        },
        child: Container(
          width: 180,
          height: 330,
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
                          constraints: BoxConstraints(
                            minWidth: 118,
                            maxWidth: 126,
                          ),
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
                            fontSize: (2.1).w,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 5, bottom: 12),
                          child: GestureDetector(
                            onTap: () {
                              PDPPopUP.openBottomSheet(context);
                            },
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF000000).withOpacity(0.06),
                                    blurRadius: 2,
                                    spreadRadius: 2,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.add,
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
                            child: Image.asset(AppAssets.like, height: 16),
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
                            height: 17,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 0,
                            ),
                            decoration: BoxDecoration(
                              color: context.theme.primaryColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Center(
                              child: CustomText(
                                "${controller.productList[index]['discount']}% + 30%",
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.whiteColor,
                              ),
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

  Widget shopByBrandSortingView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              L10Helper.of(context).shopByBrand,
              fontWeight: FontWeight.w500,
              color: AppColors.blackColor,
              fontSize: 18,
            ),
            Container(
              constraints: BoxConstraints(maxWidth: 1200, minWidth: 30),
              child: GetBuilder<BrandDetailController>(
                id: 'setSort',
                builder: (controller) {
                  return SortingMenuOption(onSelected: (value){
                    controller.selectedSortOption=value;
                    controller.update(['setSort']);
                  },selectedSorting: controller.selectedSortOption,);
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
      ],
    );
  }
}
