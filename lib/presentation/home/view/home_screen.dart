import 'package:carousel_slider/carousel_slider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/const/local_storage_constant.dart';
import 'package:map_club_new/presentation/Pdp/view/pdp_screen.dart';
import 'package:map_club_new/presentation/login/view/login_screen.dart';
import 'package:map_club_new/widgets/common_cached_network.dart';
import 'package:map_club_new/widgets/common_shimmer_widget.dart';
import 'package:map_club_new/widgets/exclusive_price_widget.dart';
import 'package:sizer/sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../main.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/common_widget.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../brand/view/brand_screen.dart';
import '../../category/controller/category_controller.dart';
import '../../deals_every_day/view/deals_every_day_screen.dart';
import '../../filter_menu/controller/filter_menu_controller.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../../sorting_menu/view/sorting_menu_screen.dart';
import '../controller/home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeController controller = Get.put(HomeController());
  CarouselSliderController carouController = CarouselSliderController();
  CategoryController categoryController = Get.put(CategoryController());
  FilterMenuController filterMenuController = Get.put(FilterMenuController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// Carousal Slider
              carousalSlider(),

              /// user Point Section
              const SizedBox(height: 20),
              (localStorage.read(LocalStorageConstant.isLogin) ?? false)
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: SizedBox(
                        height: 90,
                        child: ListView.separated(
                          separatorBuilder: (context, index) {
                            return SizedBox(width: 12);
                          },
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return Container(
                              width: 104,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: AppColors.whiteColor,
                                border: Border.all(
                                  color: AppColors.lightRedColor,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 30,
                                    width: 31,
                                    child: Stack(
                                      children: [
                                        Image.asset(
                                          controller
                                              .mapClubPrivileges[index]['img'],
                                          height: 28,
                                          width: 28,
                                        ),
                                        (controller.mapClubPrivileges[index]['isActive'] ??
                                                false)
                                            ? Align(
                                                alignment: Alignment.topRight,
                                                child: Image.asset(
                                                  AppAssets.activeDot,
                                                  height: 12,
                                                  width: 12,
                                                ),
                                              )
                                            : Container(),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  CustomText(
                                    controller
                                        .mapClubPrivileges[index]['title'],
                                    fontSize: 12,
                                    color: AppColors.textColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 2),
                                  CustomText(
                                    controller
                                        .mapClubPrivileges[index]['subTitle'],
                                    fontSize: 10,
                                    color: AppColors.textColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            );
                          },
                          itemCount: controller.mapClubPrivileges.length,
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Stack(
                        children: [
                          Container(
                            height: 140,
                            width:Get.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                image: AssetImage(
                                  "assets/images/img_previliges.png",
                                ),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          Container(
                            height: 128,
                            width: Get.width,
                            padding: EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                             // color: AppColors.transparentColor,
                             //

                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  "Discover MAPCLUB!",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 17,
                                  color: AppColors.whiteColor,
                                ),
                                SizedBox(height: 2),
                                CustomText(
                                  "Access curated perks, points, and privileges.",
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.whiteColor,
                                  fontSize: 11,
                                ),
                                SizedBox(height: 16),
                                CustomButton(
                                  width: 290,
                                  height: 38,
                                  text:
                                      "${L10Helper.of(context).login}/ ${L10Helper.of(context).signUp}",
                                  fontWeight: FontWeight.w500,
                                  onPressed: () {
                                    Get.to(() => LoginScreen());
                                  },
                                  color: AppColors.whiteColor,
                                  textColor: AppColors.themeColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
              SizedBox(
                height:
                    (localStorage.read(LocalStorageConstant.isLogin) ?? false)
                    ? 20
                    : 5,
              ),
              categoryView(),
              SizedBox(height: 35),
              // SizedBox(
              //   height: 90,
              //   child: ListView.builder(
              //       itemCount: controller.featuresList.length,
              //       itemBuilder: (context, index) {
              //     return Container();
              //   }),
              // ),
              // SizedBox(
              //   height: 20,
              // ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // pointBannerSection(),
                    // const SizedBox(height: 15),

                    /// Featured Product Slider
                    featuredProduct(),
                  ],
                ),
              ),

              /// Discounted Product Sllider
              discountProduct(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    /// title and shop by brands sorting
                    const SizedBox(height: 10),

                    /// Today's Deal
                    todayDealFilterView(),
                    const SizedBox(height: 7),
                  ],
                ),
              ),
              Container(
                // padding: EdgeInsets.symmetric(horizontal: 15),
                // margin: EdgeInsets.symmetric(horizontal: 15),
                height: 343,
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return productCard(index, 5);
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 12);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    shopByBrandSortingView(),

                    /// shop by filterview
                    shopByBrandFilterView(),

                    const SizedBox(height: 7),

                    /// brand product listview
                  ],
                ),
              ),
              SizedBox(
                height: 343,
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return productCard(index, 5);
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 12);
                  },
                ),
              ),

              /// Every day Deals banner
              const SizedBox(height:10),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: CustomText(
                    L10Helper.of(Get.context!).viewAll,
                    fontWeight: FontWeight.w500,
                    color: Get.context!.theme.primaryColor,
                    fontSize: 12,
                     textDecoration: TextDecoration.underline,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Image.asset(
                "assets/static/img_banner_sale.png",
                height: 294,
                fit: BoxFit.fill,
                width: Get.width,
              ),
              const SizedBox(height: 14),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [dealsEveryDay()],
                ),
              ),

              /// services
              Padding(
                padding: const EdgeInsets.only(top: 20, right: 15, left: 15),
                child: Container(
                  color: Colors.white,
                  height: 170,
                  child: IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Container(
                            constraints: const BoxConstraints(
                              minWidth: 30,
                              maxWidth: 130,
                            ),
                            child: commonServiceBox(
                              image: AppAssets.interNationalShip,
                              name: L10Helper.of(context).internationalShipment,
                            ),
                          ),
                        ),
                        
                        const VerticalDivider(
                          endIndent: 15,
                          indent: 15,
                          color: AppColors.dividerColor,
                          width: 1,
                        ),
                        Expanded(
                          child: Container(
                            constraints: const BoxConstraints(
                              minWidth: 30,
                              maxWidth: 130,
                            ),
                            child: commonServiceBox(
                              image: AppAssets.extended,
                              index: 2,
                              name: L10Helper.of(context).extended45Day,
                            ),
                          ),
                        ),
                        
                        const VerticalDivider(
                          endIndent: 15,
                          indent: 15,
                          color: AppColors.dividerColor,
                          width: 1,
                        ),
                        Expanded(
                          child: Container(
                            constraints: const BoxConstraints(
                              minWidth: 30,
                              maxWidth: 130,
                            ),
                            child: commonServiceBox(
                              image: AppAssets.payment,
                              name: L10Helper.of(context).securePayment,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 19,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ///               Fashion sale banner
                    Image.asset(
                      "assets/images/img_sale_banner.png",
                      height: 180,
                      width: Get.width,
                      fit: BoxFit.fill,
                    ),
                    const SizedBox(height: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// trending gadgets and viewall text
                        titleAndViewAll(
                          title: L10Helper.of(context).trendingGadgets,
                        ),
                      ],
                    ),

                    const SizedBox(height: 0),

                    /// trending gadget horizontal listview
                  ],
                ),
              ),

              SizedBox(
                height: 343,
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return productCard(index, 5);
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 12);
                  },
                ),
              ),
              Column(
                children: [
                  const SizedBox(height: 10),

                  /// Best Seller
                  bestSeller(),

                  const SizedBox(height: 10),
                ],
              ),

              /// lavis banner
              Image.asset("assets/static/img_lavis_banner.png"),

              /// apparels
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          L10Helper.of(context).apparels,
                          fontSize: 18,
                        ),
                        Container(
                          height: 25,
                          width: 25,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: context.theme.primaryColor,
                            ),
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 2),
                              child: Image.asset(
                                AppAssets.arrowNext,
                                width: 22,
                                color: AppColors.themeColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),

              SizedBox(
                height: 283,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFEBEBEB)),
                        ),
                        height: 200,
                        width: (Get.width - 45) / 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(8),
                                topLeft: Radius.circular(8),
                              ),
                              child: Image.asset(
                                "assets/static/img_apparels_banner_2.png",
                                height: 200,
                                width: (Get.width - 45) / 2,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 5),
                                  CustomText(
                                    "Confectionary",
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  const SizedBox(height: 2),
                                  CustomText(
                                    "Min 50% off",
                                    fontSize: 15,
                                    color: const Color(0xFF108934),
                                    fontWeight: FontWeight.w400,
                                  ),
                                  const SizedBox(height: 2),
                                  CustomText(
                                    "Shop Now",
                                    fontSize: 14,
                                    color: context.theme.primaryColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    itemCount: 2,
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(width: 15);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              /// double map club points
              Container(
                width: Get.width,
                height: 310,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                color: const Color(0xFFFBF0F0),
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        Image.asset(AppAssets.bni, width: 120),
                        CustomText(
                          L10Helper.of(context).doubleYourMapClub,
                          fontSize: 21.5.sp,
                          fontWeight: FontWeight.w600,
                          maxLines: 2,
                        ),
                        Row(
                          children: [
                            CustomText(
                              L10Helper.of(context).onEveryTransaction,
                              maxLines: 6,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: Image.asset(
                                "assets/static/img_map_card.png",
                                width: 50.w,
                              ),
                            ),
                          ],
                        ),

                      ],
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 108),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(AppAssets.sun1, width: 26),
                            SizedBox(width: 16),
                            Image.asset(
                              "assets/icons/icn_bni_vector.png",
                              width: 23,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 05),
                        child: Image.asset(AppAssets.sun2, width: 26),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 78, left: 145),
                      child: Image.asset(AppAssets.starWhite, height: 15),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 45, left: 10),
                      child: Container(

                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Image.asset(
                            "assets/icons/icn_star2.png",
                            height: 16,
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
      ),
    );
  }

  Widget commonServiceBox({String? image, String? name,int index=0}) {
    return Padding(
      padding: const EdgeInsets.only(left: 0),
      child: Column(

        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image!, height: 30),
          const SizedBox(height: 12),
          Container(
           //  color: Colors.amber,
            height: 55.sp,
            child: Align(
              alignment: Alignment.center,
              child: Padding(
                padding:  EdgeInsets.only(left: index==2?3:0),
                child: CustomText(
                  name,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  maxLines: 3,
                  color: context.theme.primaryColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget bestSeller() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: titleAndViewAll(title: L10Helper.of(context).bestSellers),
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 343,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: 5,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return productCard(index, 5);
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(width: 12);
            },
          ),
        ),
      ],
    );
  }

  Widget productCard(int index, int length) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 10,
        top: 5,
        left: index == 0 ? 15 : 0,
        right: length - 1 == index ? 15 : 0,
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
                SizedBox(height: 3,),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget carousalSlider() {
    return Column(
      children: [
        SizedBox(
          height: 30.h,
          child: Stack(
            children: [
              CarouselSlider.builder(
                itemCount: 4,
                carouselController: carouController!,
                itemBuilder:
                    (
                      BuildContext context,
                      int itemIndex,
                      int pageViewIndex,
                    ) => SizedBox(
                      height: 30.h,
                      width: Get.width,
                      child: Image.asset(
                        "assets/static/img_carosal_banner.png",
                      ),
                      // CustomCachedNetwork(
                      //   imageUrl: "https://img.freepik.com/premium-vector/black-"
                      //       "friday-online-shopping-banner-online-"
                      //       "shopping-mobile-phone-website-banner_42705-121.jpg",
                      //   boxFit: BoxFit.fill,
                      // ),
                    ),
                options: CarouselOptions(
                  height: 30.h,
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
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: GetBuilder<HomeController>(
                    id: "carousalIndex",
                    builder: (controller) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(4, (index) {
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
                              ),
                              color: controller.currentSliderIndex == index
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
        ),
      ],
    );
  }

  Widget pointBannerSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 22),
      height: 115,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.pointBanner),
          fit: BoxFit.fill,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(AppAssets.pointIcon, height: 25),
                  const SizedBox(width: 10),
                  CustomText(
                    "1.200",
                    fontWeight: FontWeight.w600,
                    color: AppColors.whiteColor,
                    fontSize: 15,
                  ),
                  const SizedBox(width: 5),
                  Column(
                    children: [
                      CustomText(
                        L10Helper.of(context).points,
                        fontWeight: FontWeight.w400,
                        color: AppColors.whiteColor,
                        fontSize: 11,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "200 ${L10Helper.of(context).points}",
                      fontSize: 12,
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                    ),
                    CustomText(
                      "expiring on 31/12/2025",
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      color: AppColors.whiteColor,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: CustomButton(
              text: L10Helper.of(context).earnMore,
              onPressed: () {},
              fontWeight: FontWeight.w600,
              color: AppColors.whiteColor,
              textColor: context.theme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget featuredProduct() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleAndViewAll(title: L10Helper.of(context).featuredProducts),
        const SizedBox(height: 15),
        SizedBox(
          height: 205,
          child: CarouselSlider.builder(
            itemCount: 4,
            itemBuilder:
                (
                  BuildContext context,
                  int itemIndex,
                  int pageViewIndex,
                ) => Container(
                  height: 205,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE6E6E6)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              exclusivePrice(),
                              const SizedBox(height: 8),
                              CustomText(
                                "Great Quality at\nAffordable Price",
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                              const SizedBox(height: 8),
                              CustomText(
                                "Good To Have product",
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF6B7280),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                height: 40,
                                width: 100,
                                decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppColors.themeColor,
                                  ),
                                ),
                                child: Center(
                                  child: CustomText(
                                    L10Helper.of(context).shopNow,
                                    fontSize: 12,
                                    color: context.theme.primaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: SizedBox(
                          height: 170,
                          child: Image.asset(
                            "assets/static/img_hair_product.png",
                          ),
                          // CustomCachedNetwork(
                          //   imageUrl:
                          //       "https://www.antmascot.com/_next/image?url=https%3A%2F%2Fd3olmw93qe7qxx.cloudfront.net%2Fimages%2Fproducts%2FHD_HD3191.jpg&w=3840&q=45",
                          // ),
                        ),
                      ),
                    ],
                  ),
                ),
            options: CarouselOptions(
              height: 205,
              viewportFraction: 1,
              enlargeCenterPage: true,
              autoPlay: true,
              onPageChanged: (index, v) {
                controller.currentSliderIndex = index;
                controller.update(['featuredIndex']);
              },
            ),
          ),
        ),
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: GetBuilder<HomeController>(
              id: "featuredIndex",
              builder: (controller) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (index) {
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
        const SizedBox(height: 15),
      ],
    );
  }

  Widget discountProduct() {
    return Container(
      height: 250,
      // color: Colors.amber,
      width: Get.width,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: CarouselSlider.builder(
                carouselController: carouController,
                itemCount: 8,
                itemBuilder:
                    (BuildContext context, int itemIndex, int pageViewIndex) {
                      print('controller ........... ${itemIndex}');
                      return Container(
                        height: 250,
                        width: Get.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: SizedBox(
                          width: Get.width,
                          // height: 30.h,
                          child: Image.asset(
                            "assets/static/img_featured_banner.png",
                            fit: BoxFit.fill,
                          ),
                          // CustomCachedNetwork(
                          //   key: ValueKey("$itemIndex"),
                          //   imageUrl:
                          //       "https://www.shutterstock.com/image-vector/black-friday-online-shopping-banner-600w-1532255795.jpg",
                          //   borderRadius: 11,
                          //   boxFit: BoxFit.fill,
                          // ),
                        ),
                      );
                    },
                options: CarouselOptions(
                  autoPlay: false,
                  viewportFraction: 1,
                  enlargeCenterPage: true,
                  onPageChanged: (val, r) {
                    controller.discountedIndex = val;
                    controller.update(['discountedSlider']);
                  },
                  height: 250,
                  // aspectRatio: 1.0,
                  initialPage: 0,
                ),
                // options: CarouselOptions(
                //     height: 220,
                //     aspectRatio: 1,
                //     viewportFraction: 1,
                //     reverse: true,
                //     enlargeCenterPage: true,
                //     onPageChanged: (index, v) {
                //       controller.currentSliderIndex = index;
                //       controller.update(['carousalIndex']);
                //     }),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 24, left: 30),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: GetBuilder<HomeController>(
                id: "discountedSlider",
                builder: (controller) {
                  return AnimatedSmoothIndicator(
                    activeIndex: controller.discountedIndex,
                    count: 8,
                    effect: ExpandingDotsEffect(
                      strokeWidth: 2,
                      dotHeight: 8,
                      dotWidth: 8,
                      spacing: 7,
                      activeDotColor: AppColors.whiteColor,
                      dotColor: AppColors.whiteColor,
                      expansionFactor: 3.3,
                    ),
                  );
                },
              ),
            ),
          ),

          // Padding(
          //   padding: const EdgeInsets.only(bottom: 20, left: 30),
          //   child: Align(
          //     alignment: Alignment.bottomLeft,
          //     child: GetBuilder<HomeController>(
          //       id: "discountedSlider",
          //       builder: (controller) {
          //         return Row(
          //           mainAxisAlignment: MainAxisAlignment.start,
          //           children: List.generate(
          //             4,
          //             (index) {
          //               return AnimatedContainer(
          //                 duration: const Duration(milliseconds: 300),
          //                 curve: Curves.easeInCubic,
          //                 // controller.left
          //                 //     ? Curves.easeOut
          //                 //     : Curves.easeInOut,
          //                 margin: const EdgeInsets.symmetric(horizontal: 4.0),
          //                 height: (controller.discountedIndex == index)
          //                     ? 7.sp
          //                     : 7.sp,
          //                 width: (controller.discountedIndex == index)
          //                     ? 23.sp
          //                     : 7.sp,
          //                 // Wider when active
          //                 decoration: BoxDecoration(
          //                   border: Border.all(color: AppColors.whiteColor),
          //                   color: AppColors.whiteColor,
          //                   borderRadius: BorderRadius.circular(5),
          //                 ),
          //               );
          //             },
          //           ),
          //         );
          //       },
          //     ),
          //   ),
          // ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.left = true;
                      carouController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.linear,
                      );
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFF3F9FB),
                        border: Border.all(width: 3, color: Color(0xFFF1F1F1)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.lightBorderColorColor,
                            blurRadius: 2,
                            offset: Offset(-2, 0),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 0),
                          child: Icon(
                            Icons.arrow_back_ios_rounded,
                            color: context.theme.primaryColor,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.left = false;
                      print('clicked.....');
                      carouController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.linear,
                      );
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFF3F9FB),
                        border: Border.all(width: 3, color: Color(0xFFF1F1F1)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.lightBorderColorColor,
                            blurRadius: 2,
                            offset: Offset(2, 0),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 1),
                          child: Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: context.theme.primaryColor,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Alignment _getAlignment(int index) {
    switch (index) {
      case 0:
        return Alignment.centerLeft;
      case 1:
        return Alignment(-0.3, 0); // tweak based on spacing
      case 2:
        return Alignment(0.3, 0);
      case 3:
        return Alignment.centerRight;
      default:
        return Alignment.centerLeft;
    }
  }

  Widget shopByBrandSortingView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 5),
        Align(
          alignment: Alignment.topRight,
          child: GestureDetector(
            onTap: () {
              Get.to(() => BrandScreen());
            },
            child: CustomText(
              L10Helper.of(Get.context!).viewAll,
              fontWeight: FontWeight.w500,
              color: Get.context!.theme.primaryColor,
              fontSize: 12,
              //  textDecoration: TextDecoration.underline,
            ),
          ),
        ),
        SizedBox(height: 5),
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
              child: GetBuilder<HomeController>(
                id: 'setSort',
                builder: (controller) {
                  return SortingMenuOption(onSelected: (value){
                    controller.selectedSortOptionShoping=value;
                    controller.update(['setSort']);
                  },selectedSorting: controller.selectedSortOptionShoping,);
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
      ],
    );
  }

  Widget todayDealFilterView() {
    return Column(
      children: [
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              L10Helper.of(context).todaysDeal,
              fontWeight: FontWeight.w500,
              color: AppColors.blackColor,
              fontSize: 18,
            ),
            Container(
              constraints: BoxConstraints(maxWidth: 1200, minWidth: 30),
              child: GetBuilder<HomeController>(
                id: 'setSort',
                builder: (controller) {
                  return SortingMenuOption(onSelected: (value){
                    controller.selectedSortOptionTodayDeal=value;
                    print('selectedOption  ${controller.selectedSortOptionTodayDeal}');
                    controller.update(['setSort']);
                  },selectedSorting: controller.selectedSortOptionTodayDeal,);
                },
              ),
            ),
          ],
        ),

        const SizedBox(height: 5),
        SizedBox(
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
                  itemCount: controller.dealOption.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return GetBuilder<HomeController>(
                      id: 'selectBrand',
                      builder: (controller) {
                        return GestureDetector(
                          onTap: () {
                            print('tapped......');
                            controller.selectedDealOption =
                                controller.dealOption[index];
                            controller.update(['selectBrand']);
                          },
                          child: Container(
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              border: Border.all(
                                color:
                                    (controller.selectedDealOption ==
                                        controller.dealOption[index])
                                    ? context.theme.primaryColor
                                    : AppColors.lightBorderColorColor,
                              ),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Center(
                              child: Row(
                                children: [
                                  Center(
                                    child: CustomText(
                                      controller.dealOption[index]['name'],
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 8);
                  },
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
        SizedBox(
          height: 40,

          child: ListView.separated(
            itemCount: controller.dealSubCatOption.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GetBuilder<HomeController>(
                id: 'selectBrand',
                builder: (controller) {
                  return GestureDetector(
                    onTap: () {
                      print('tapped......');
                      controller.selectedDealOption =
                          controller.dealSubCatOption[index];
                      controller.update(['selectBrand']);
                    },
                    child: Container(
                      height: 35,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        border: Border.all(
                          color:
                              (controller.selectedDealOption ==
                                  controller.dealSubCatOption[index])
                              ? context.theme.primaryColor
                              : AppColors.lightBorderColorColor,
                        ),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            Center(
                              child: CustomText(
                                controller.dealSubCatOption[index]['name'],
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(width: 8);
            },
          ),
        ),
      ],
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
                return GetBuilder<HomeController>(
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

  Widget dealsEveryDay() {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleAndViewAll(
              title: L10Helper.of(context).dealsEveryDay,
              function: () {
                Get.to(() => const DealsEveryDayScreen());
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 40,
          child: ListView.builder(
            itemCount: controller.dealsFilterList.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GetBuilder<HomeController>(
                id: 'dealEveryBrand',
                builder: (controller) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: GestureDetector(
                      onTap: () {
                        print('tapped......');
                        controller.selectedEveryDealOption =
                            controller.dealsFilterList[index];
                        controller.update(['dealEveryBrand']);
                      },
                      child: Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          border: Border.all(
                            color:
                                (controller.selectedEveryDealOption ==
                                    controller.dealsFilterList[index])
                                ? context.theme.primaryColor
                                : AppColors.lightBorderColorColor,
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Row(
                            children: [
                              Center(
                                child: CustomText(
                                  controller.dealsFilterList[index],
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        carousalSliderForDeals(),
      ],
    );
  }

  Widget carousalSliderForDeals() {
    return Column(
      children: [
        SizedBox(
          height: 26.h,
          child: CarouselSlider.builder(
            itemCount: 4,
            itemBuilder:
                (
                  BuildContext context,
                  int itemIndex,
                  int pageViewIndex,
                ) => SizedBox(
                  height: 26.h,
                  width: Get.width,
                  child: Image.asset(
                    "assets/static/img_every_day_deal_banner.png",
                    fit: BoxFit.fill,
                  ),
                  // CustomCachedNetwork(
                  //   imageUrl: "https://img.freepik.com/premium-vector/black-"
                  //       "friday-online-shopping-banner-online-"
                  //       "shopping-mobile-phone-website-banner_42705-121.jpg",
                  //   boxFit: BoxFit.fill,
                  // ),
                ),
            options: CarouselOptions(
              height: 26.h,
              aspectRatio: 1,
              viewportFraction: 1,
              enlargeCenterPage: true,
              autoPlay: true,
              onPageChanged: (index, v) {
                controller.currentDealsIndex = index;
                controller.update(['carousalCurrentIndex']);
              },
            ),
          ),
        ),
        const SizedBox(height: 13),
        GetBuilder<HomeController>(
          id: "carousalCurrentIndex",
          builder: (controller) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  height: 8,
                  width: 8,
                  // Wider when active
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: (controller.currentDealsIndex == index)
                          ? AppColors.transparentColor
                          : AppColors.hintColor,
                    ),
                    color: controller.currentDealsIndex == index
                        ? context.theme.primaryColor
                        : AppColors.lightRedColor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                );
              }),
            );
          },
        ),
      ],
    );
  }

  Widget categoryView() {
    return GetBuilder<HomeController>(
      id: 'isLoading',
      builder: (controller) {
        return Container(
          constraints: BoxConstraints(minWidth: 80, minHeight: 130),
          padding: EdgeInsets.symmetric(horizontal: 15),
          width: Get.width,
          child: controller.isDataLoad
              ? CommonShimmerWidget(
                  height: 120,
                  width: Get.width,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    //
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          L10Helper.of(context).shopByCategory,
                          fontSize: 19,
                          fontWeight: FontWeight.w500,
                        ),
                        CustomText(
                          L10Helper.of(context).editOrder,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.themeColor,
                        ),
                      ],
                    ),
                    SizedBox(height: 14),
                    SizedBox(
                      height: 82,
                      child: ListView.separated(
                        shrinkWrap: true,
                        separatorBuilder: (context, index) {
                          return SizedBox(width: 19);
                        },
                        itemCount: controller.categoryData.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Container(
                            // width: 59,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  height: 59,
                                  width: 59,
                                  decoration: BoxDecoration(
                                    color: AppColors.transparentColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.lightRedColor,
                                    ),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: CustomCachedNetwork(
                                        key: ValueKey(
                                          controller
                                                  .categoryData[index]
                                                  .image ??
                                              '',
                                        ),
                                        imageUrl:
                                            controller
                                                .categoryData[index]
                                                .image ??
                                            '',
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 7),
                                CustomText(
                                  controller.categoryData[index].name,
                                  maxLines: 3,
                                  fontSize: 11.5,
                                  color: Color(0xFF362526),
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
