import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/const/app_constant.dart';
import 'package:map_club_new/presentation/map_club_online_orders/controller/map-club_online_orders_controller.dart';
import 'package:map_club_new/presentation/order_cancelled/view/order_cancelled_screen.dart';
import 'package:map_club_new/presentation/order_returned/view/order_returned_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

class MapClubOnlineOrdersScreen extends StatefulWidget {
  const MapClubOnlineOrdersScreen({super.key});

  @override
  State<MapClubOnlineOrdersScreen> createState() =>
      _MapClubOnlineOrdersScreenState();
}

class _MapClubOnlineOrdersScreenState extends State<MapClubOnlineOrdersScreen> {
  OnlineOrdersController controller = Get.put(OnlineOrdersController());
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomLogoAppBar(),
      backgroundColor: AppColors.lightBgColor,
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 20),
          child: Column(
            children: [
              CustomTextField(
                searchController,
                height: 42,
                borderColor: AppColors.lightBorderColorColor,
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Icon(
                    Icons.search,
                    color: AppColors.themeColor,
                    size: 22,
                  ),
                ),

                hintText: L10Helper.of(context).search,
                topPadding: 9,
                radius: 50,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Theme(
                        data: Theme.of(context).copyWith(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          dividerColor: Colors.transparent,

                          iconTheme: IconThemeData(
                            color: AppColors.darkTextColor,
                            size: 27,
                          ),
                        ),
                        child: ExpansionTile(
                          backgroundColor: AppColors.transparentColor,
                          iconColor: AppColors.blackColor,
                          tilePadding: EdgeInsets.only(right: 2),
                          initiallyExpanded: true,

                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CustomText(
                                    L10Helper.of(context).delivered,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  SizedBox(width: 8),
                                  Image.asset(AppAssets.delivered, height: 17),
                                ],
                              ),
                              CustomText(
                                "On Monday, 9 June",
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor,
                                fontSize: 12,
                              ),
                            ],
                          ),
                          children: [
                            ListView.separated(
                              shrinkWrap: true,
                              itemCount: 4,
                              physics: NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 12);
                              },
                              itemBuilder: (context, index) {
                                return InkWell(
                                  highlightColor: AppColors.transparentColor,
                                  splashColor: AppColors.transparentColor,
                                  focusColor: AppColors.transparentColor,
                                  hoverColor: AppColors.transparentColor,
                                  onTap: () {
                                    Get.to(() => OrderCancelledScreen());
                                  },
                                  child: Container(
                                    // height: 210,
                                    padding: EdgeInsets.all(8),

                                    decoration: BoxDecoration(
                                      color: Color(0xFFFEF8F9),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                            child: Image.asset(
                                              "assets/static/img_product_bg.png",
                                              width: 141,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(height: 6),
                                                Align(
                                                  alignment: Alignment.topRight,
                                                  child: Icon(
                                                    Icons.arrow_forward_ios,
                                                    size: 17,
                                                  ),
                                                  // child: Image.asset(
                                                  //   AppAssets.arrowNextSharp,
                                                  //   color: AppColors.darkTextColor,
                                                  //   height: 16,
                                                  // ),
                                                ),
                                                SizedBox(height: 8),
                                                CustomText(
                                                  "Mango",
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily:
                                                      AppConstant.futura,
                                                  fontSize: 16,
                                                ),
                                                SizedBox(height: 4),
                                                CustomText(
                                                  "Elegant Full Length Strapless Jumpsuit",
                                                  fontFamily:
                                                      AppConstant.futura,
                                                  color: AppColors.textColor,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  maxLines: 3,
                                                ),
                                                SizedBox(height: 5),
                                                CustomText(
                                                  "Seller: Blue Horizons",
                                                  color: AppColors.textColor,
                                                  fontFamily:
                                                      AppConstant.futura,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  maxLines: 3,
                                                ),
                                                SizedBox(height: 10),
                                                Row(
                                                  children: [
                                                    CustomText(
                                                      "${L10Helper.of(context).size}: L",
                                                      color:
                                                          AppColors.blackColor,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      // fontFamily: AppConstant.futura,
                                                    ),
                                                    SizedBox(width: 20),
                                                    CustomText(
                                                      "${L10Helper.of(context).qty}: 1",
                                                      color:
                                                          AppColors.blackColor,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    //  fontFamily: AppConstant.futura,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 6),
                                                CustomText(
                                                  L10Helper.of(
                                                    context,
                                                  ).rateReview,
                                                  fontWeight: FontWeight.w500,
                                                 // fontFamily: AppConstant.futura,
                                                  fontSize: 12,
                                                ),
                                                SizedBox(height: 4),
                                                RatingBar(
                                                  itemPadding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 3,
                                                  ),
                                                  itemSize: 20,

                                                  ratingWidget: RatingWidget(
                                                    full: Image.asset(
                                                      AppAssets.rate,
                                                      height: 20,
                                                      color:
                                                      AppColors.ratingColor,
                                                    ),
                                                    half: Image.asset(
                                                      AppAssets.emptyFillStar,
                                                      height: 20,
                                                    ),
                                                    empty: Image.asset(
                                                      AppAssets.emptyFillStar,
                                                      height: 20,
                                                    ),
                                                  ),
                                                  allowHalfRating: false,
                                                  initialRating: 0,
                                                  onRatingUpdate: (rating) {},
                                                  itemCount: 5,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 14),
                      Divider(color: Color(0xFFB4B4B4).withAlpha(90)),
                      SizedBox(height: 14),
                      Theme(
                        data: Theme.of(context).copyWith(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          dividerColor: Colors.transparent,
                          iconTheme: IconThemeData(
                            color: AppColors.darkTextColor,
                            size: 27,
                          ),
                        ),
                        child: ExpansionTile(
                          backgroundColor: AppColors.transparentColor,
                          iconColor: AppColors.blackColor,
                          tilePadding: EdgeInsets.only(right: 2),
                          initiallyExpanded: true,

                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CustomText(
                                    L10Helper.of(context).pickedUp,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  SizedBox(width: 8),
                                  Image.asset(AppAssets.pickUp, height: 20),
                                ],
                              ),
                              CustomText(
                                "On Monday, 7 May",
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor,
                                fontSize: 12,
                              ),
                            ],
                          ),
                          children: [
                            ListView.separated(
                              shrinkWrap: true,
                              itemCount: 4,
                              physics: NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 12);
                              },
                              itemBuilder: (context, index) {
                                return InkWell(
                                  hoverColor: AppColors.transparentColor,
                                  focusColor: AppColors.transparentColor,
                                  splashColor: AppColors.transparentColor,
                                  highlightColor: AppColors.transparentColor,
                                  onTap: (){
                                    Get.to(() => OrderReturnedScreen());

                                  },
                                  child: Container(
                                    // height: 210,
                                    padding: EdgeInsets.all(8),

                                    decoration: BoxDecoration(
                                      color: Color(0xFFFEF8F9),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                            child: Image.asset(
                                              "assets/static/img_product_bg.png",
                                              width: 141,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(height: 6),
                                                Align(
                                                  alignment: Alignment.topRight,
                                                  child: Icon(
                                                    Icons.arrow_forward_ios,
                                                    size: 17,
                                                  ),
                                                ),
                                                SizedBox(height: 8),
                                                CustomText(
                                                  "Mango",
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: AppConstant.futura,
                                                  fontSize: 16,
                                                ),
                                                SizedBox(height: 4),
                                                CustomText(
                                                  "Elegant Full Length Strapless Jumpsuit",
                                                  fontFamily: AppConstant.futura,
                                                  color: AppColors.textColor,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  maxLines: 3,
                                                ),
                                                SizedBox(height: 5),
                                                CustomText(
                                                  "Seller: Blue Horizons",
                                                  color: AppColors.textColor,
                                                  fontFamily: AppConstant.futura,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  maxLines: 3,
                                                ),
                                                SizedBox(height: 10),
                                                Row(
                                                  children: [
                                                    CustomText(
                                                      "${L10Helper.of(context).size}: L",
                                                      color: AppColors.blackColor,
                                                      fontSize: 13,
                                                      fontWeight: FontWeight.w500,
                                                    //  fontFamily: AppConstant.futura,
                                                    ),
                                                    SizedBox(width: 20),
                                                    CustomText(
                                                      "${L10Helper.of(context).qty}: 1",
                                                      color: AppColors.blackColor,
                                                      fontSize: 13,
                                                      fontWeight: FontWeight.w500,
                                                     // fontFamily: AppConstant.futura,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 6),
                                                CustomText(
                                                  L10Helper.of(
                                                    context,
                                                  ).rateReview,
                                                  fontWeight: FontWeight.w500,
                                                 // fontFamily: AppConstant.futura,
                                                  fontSize: 13,
                                                ),
                                                SizedBox(height: 4),
                                                RatingBar(
                                                  itemPadding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 3,
                                                      ),
                                                  itemSize: 20,

                                                  ratingWidget: RatingWidget(
                                                    full: Image.asset(
                                                      AppAssets.rate,
                                                      height: 20,
                                                      color:
                                                          AppColors.ratingColor,
                                                    ),
                                                    half: Image.asset(
                                                      AppAssets.emptyFillStar,
                                                      height: 20,
                                                    ),
                                                    empty: Image.asset(
                                                      AppAssets.emptyFillStar,
                                                      height: 20,
                                                    ),
                                                  ),
                                                  allowHalfRating: false,
                                                  initialRating: 0,
                                                  onRatingUpdate: (rating) {},
                                                  itemCount: 5,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 14),
                      Divider(color: Color(0xFFB4B4B4).withAlpha(90)),
                      SizedBox(height: 14),
                      Theme(
                        data: Theme.of(context).copyWith(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          dividerColor: Colors.transparent,
                          iconTheme: IconThemeData(
                            color: AppColors.darkTextColor,
                            size: 27,
                          ),
                        ),
                        child: ExpansionTile(
                          backgroundColor: AppColors.transparentColor,
                          iconColor: AppColors.blackColor,
                          tilePadding: EdgeInsets.only(right: 2),
                          initiallyExpanded: true,

                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CustomText(
                                    L10Helper.of(context).cancelled,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                              CustomText(
                                "On Wed, 7 May",
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor,
                                fontSize: 12,
                              ),
                            ],
                          ),
                          children: [
                            ListView.separated(
                              shrinkWrap: true,
                              itemCount: 4,
                              physics: NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 12);
                              },
                              itemBuilder: (context, index) {
                                return InkWell(
                                  hoverColor: AppColors.transparentColor,
                                  focusColor: AppColors.transparentColor,
                                  splashColor: AppColors.transparentColor,
                                  highlightColor: AppColors.transparentColor,
                                  onTap: (){
                                    Get.to(() => OrderCancelledScreen());

                                  },
                                  child: Container(
                                    // height: 210,
                                    padding: EdgeInsets.all(8),

                                    decoration: BoxDecoration(
                                      color: Color(0xFFFEF8F9),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                            child: Image.asset(
                                              "assets/static/img_product_bg.png",
                                              width: 141,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(height: 6),
                                                Align(
                                                  alignment: Alignment.topRight,
                                                  child: Icon(
                                                    Icons.arrow_forward_ios,
                                                    size: 17,
                                                  ),
                                                ),
                                                SizedBox(height: 8),
                                                CustomText(
                                                  "Mango",
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: AppConstant.futura,
                                                  fontSize: 16,
                                                ),
                                                SizedBox(height: 4),
                                                CustomText(
                                                  "Elegant Full Length Strapless Jumpsuit",
                                                  fontFamily: AppConstant.futura,
                                                  color: AppColors.textColor,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  maxLines: 3,
                                                ),
                                                SizedBox(height: 5),
                                                CustomText(
                                                  "Seller: Blue Horizons",
                                                  color: AppColors.textColor,
                                                  fontFamily: AppConstant.futura,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  maxLines: 3,
                                                ),
                                                SizedBox(height: 10),
                                                Row(
                                                  children: [
                                                    CustomText(
                                                      "${L10Helper.of(context).size}: L",
                                                      color: AppColors.blackColor,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w500,
                                                      //fontFamily: AppConstant.futura,
                                                    ),
                                                    SizedBox(width: 20),
                                                    CustomText(
                                                      "${L10Helper.of(context).qty}: 1",
                                                      color: AppColors.blackColor,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w500,
                                                     // fontFamily: AppConstant.futura,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 6),
                                                CustomText(
                                                  L10Helper.of(
                                                    context,
                                                  ).rateReview,
                                                  fontWeight: FontWeight.w500,
                                                 // fontFamily: AppConstant.futura,
                                                  fontSize: 12,
                                                ),
                                                SizedBox(height: 4),
                                                RatingBar(
                                                  itemPadding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 3,
                                                  ),
                                                  itemSize: 20,

                                                  ratingWidget: RatingWidget(
                                                    full: Image.asset(
                                                      AppAssets.rate,
                                                      height: 20,
                                                      color:
                                                      AppColors.ratingColor,
                                                    ),
                                                    half: Image.asset(
                                                      AppAssets.emptyFillStar,
                                                      height: 20,
                                                    ),
                                                    empty: Image.asset(
                                                      AppAssets.emptyFillStar,
                                                      height: 20,
                                                    ),
                                                  ),
                                                  allowHalfRating: false,
                                                  initialRating: 0,
                                                  onRatingUpdate: (rating) {},
                                                  itemCount: 5,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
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
}
