import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/pep/controller/search_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_bottom_nav_bar.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../controller/search_controller.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  SearchPageController controller = Get.put(SearchPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBgColor,

      body: SafeArea(
        child: Container(
          child: Column(
            children: [
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: CustomTextField(
                  height: 40,
                  controller.search,
                  onChanged: (val) {
                    if (val.isNotEmpty) {
                      if (controller.recentSearchCopy
                          .where(
                            (ele) =>
                                ele.toString().toLowerCase().startsWith(val.toLowerCase()),
                          )
                          .isNotEmpty) {
                        controller.recentSearch = List.from(
                          controller.recentSearchCopy.where(
                            (ele) =>
                                ele.toString().toLowerCase().startsWith(val.toLowerCase()),
                          ),
                        );
                      } else {
                        controller.recentSearch.clear();
                      }
                    } else {
                      controller.recentSearch = List.from(
                        controller.recentSearchCopy,
                      );
                    }
                    controller.update(['search']);
                  },
                  topPadding: 9,
                  radius: 25,
                  borderColor: AppColors.lightBorderColorColor,
                  hintText: L10Helper.of(context).searchForNow,
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Image.asset(
                      AppAssets.search2,
                      width: 20,
                      color: Color(0xFF9A9A9A),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                  L10Helper.of(context).recentSearchHistory,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                                CustomText(
                                  L10Helper.of(context).clear,
                                  color: AppColors.themeColor,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            GetBuilder<SearchPageController>(
                              id:'search',
                              builder: (controller) {
                                return Wrap(
                                  children: [
                                    for (
                                      int i = 0;
                                      i < controller.recentSearch.length;
                                      i++
                                    )
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0,
                                          vertical: 4,
                                        ),
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 6,
                                            horizontal: 12,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.whiteColor,
                                            borderRadius: BorderRadius.circular(20),
                                            border: Border.all(
                                              color: AppColors.borderColor,
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              CustomText(
                                                controller.recentSearch[i],
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                  ],
                                );
                              }
                            ),
                            SizedBox(height: 18),

                            CustomText(
                              L10Helper.of(context).recentlyViewed,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),

                            // SizedBox(height: 10,),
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
                      SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: CustomText(
                          L10Helper.of(context).youMightAlso,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 16),
                      Container(
                        height: 135,
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return Container(
                              width: 73,
                              child: Column(
                                children: [
                                  Container(
                                    height: 72,
                                    width: 72,
                                    decoration: BoxDecoration(
                                      color: AppColors.whiteColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: ClipOval(
                                      child: Image.asset(
                                        controller.youAlsoNeed[index]['img'],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  CustomText(
                                    controller.youAlsoNeed[index]['name'],
                                    fontSize: 12,

                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(width: 15);
                          },
                          itemCount: controller.youAlsoNeed.length,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: CustomText(
                          L10Helper.of(context).recommended,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 10),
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
                    ],
                  ),
                ),
              ),
            ],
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
                SizedBox(height: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
