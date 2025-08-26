import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/Common_widget.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../controller/deals_every_day_controller.dart';

class DealsEveryDayDetailScreen extends StatefulWidget {
  const DealsEveryDayDetailScreen({super.key});

  @override
  State<DealsEveryDayDetailScreen> createState() =>
      _DealsEveryDayDetailScreenState();
}

class _DealsEveryDayDetailScreenState extends State<DealsEveryDayDetailScreen> {
  DealsEveryDayController controller = Get.put(DealsEveryDayController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        title: L10Helper.of(context).dealsEveryDay,
        isLike: true,
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("assets/static/img_deals_every_day_detail.png"),
                const SizedBox(height: 13),
                CustomText(
                  L10Helper.of(context).termsAndConditions,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "1.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),

                          Expanded(
                            child: CustomText(
                              "Offer valid only on select Apple products listed under the promotional "
                              "banner on our website.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "2.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          Expanded(
                            child: CustomText(
                              "Points will be awarded only on successful purchases made during the promotion period.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "3.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),

                          Expanded(
                            child: CustomText(
                              "Promotion period: 6–26 June 2025. Purchases made outside this window will not be eligible for bonus points.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "4.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          Expanded(
                            child: CustomText(
                              "100,000 MAPCLUB Points will be credited to your account within 7 working days after the order is delivered and not returned.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "5.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          Expanded(
                            child: CustomText(
                              "This offer is applicable to registered users with verified accounts on our platform.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "6.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          Expanded(
                            child: CustomText(
                              "A maximum of 100,000 MAPCLUB Points can be earned per user during the promotion",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "7.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          Expanded(
                            child: CustomText(
                              "Points earned through this offer cannot be transferred, exchanged, or redeemed for cash.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          CustomText(
                            "8.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          Expanded(
                            child: CustomText(
                              "8. In case of product returns or cancellations, the awarded points will be revoked.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          CustomText(
                            "9.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          Expanded(
                            child: CustomText(
                              "This offer cannot be combined with other ongoing promotions, discount codes, or loyalty rewards unless stated otherwise.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "10.  ",
                            maxLines: 4,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          Expanded(
                            child: CustomText(
                              "We reserve the right to amend or withdraw this promotion at any time without prior notice.",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 13),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: titleAndViewAll(
                    title: L10Helper.of(context).searchByGender,
                    isSubTitle: false,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    categoryCard(
                      name: L10Helper.of(context).men,
                      img: 'assets/static/img_men.png',
                      function: () {},
                    ),
                    categoryCard(
                      name: L10Helper.of(context).women,
                      img: 'assets/static/img_women.png',
                    ),
                    categoryCard(
                      name: L10Helper.of(context).kids,
                      img: 'assets/static/img_child.png',
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                titleAndViewAll(
                  title: L10Helper.of(context).coolDeals,
                  isSubTitle: false,
                ),
                const SizedBox(height: 15),
                const ClipRRect(),
                Image.asset("assets/static/img_puma_banner.png"),
                SizedBox(height: 16),
                Image.asset("assets/static/img_banner_pink.png"),
                SizedBox(height: 16),
                Image.asset("assets/static/img_banner_peach.png"),
                const SizedBox(height: 13),
                titleAndViewAll(
                  title: L10Helper.of(context).searchByCat,
                  function: () {},
                  isSubTitle: false,
                ),
                const SizedBox(height: 10),
                Container(
                  // height: 400,
                  child: GridView.builder(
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
                      );
                    },
                  ),
                ),
                const SizedBox(height: 13),
                bestSeller(L10Helper.of(context).bestsellers),
                const SizedBox(height: 13),
                newArrival(L10Helper.of(context).newArrival),
                const SizedBox(height: 10),
                newArrival(L10Helper.of(context).youMayAlsoLike),
                SizedBox(height: 20,)
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget newArrival(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleAndViewAll(title: title, isSubTitle: false),

        const SizedBox(height: 12),
        SizedBox(
          height: 330,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: 5,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return productCard(index);
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(width: 15);
            },
          ),
        ),
      ],
    );
  }

  Widget bestSeller(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleAndViewAll(title: title, isSubTitle: true),

        const SizedBox(height: 12),
        SizedBox(
          height: 330,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: 5,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return productCard(index);
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(width: 15);
            },
          ),
        ),
      ],
    );
  }

  Widget productCard(int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: GestureDetector(
        onTap: () {
          Get.to(() => ProductDetailScreen());
        },
        child: Container(
          width: 180,
          height: 236,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor,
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
                              bottomLeft: Radius.circular(3.5),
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
}
