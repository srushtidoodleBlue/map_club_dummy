import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/widgets/confirmation_dialog.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/common_expansiontile.dart';
import '../../../widgets/common_widget.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../checkout/view/check_out_screen.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../controller/cart_controller.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  CartController controller = Get.put(CartController());
  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: checkOutDetail(),
      appBar: BackArrowAppBar(
        title: L10Helper.of(context).shoppingCart,
        isLike: true,
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: AppColors.whiteColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // Icon(
                          //   Icons.check_box_outline_blank_rounded,
                          //   color: AppColors.textColor,
                          //   size: 18,
                          // ),
                          Image.asset(AppAssets.checkBox, height: 14),
                          const SizedBox(width: 10),
                          CustomText(
                            L10Helper.of(context).selectAllItems,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 30, top: 10),
                        child: CustomText(
                          L10Helper.of(context).items,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      GetBuilder<CartController>(
                        id: "cartList",
                        builder: (controller) {
                          return ListView.separated(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: controller.itemCart,
                            itemBuilder: (context, index) {
                              return Container(
                                child: Row(
                                  children: [
                                    Image.asset(AppAssets.checkBox, height: 14),

                                    const SizedBox(width: 8),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.asset(
                                        "assets/static/img_product_bg.png",
                                        height: 63,
                                        width: 48,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              CustomText(
                                                "Mango",
                                                fontSize: 16,
                                                color: AppColors.blackColor,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  showLoader();
                                                  Future.delayed(
                                                    Duration(milliseconds: 500),
                                                    () {
                                                      hideLoader();
                                                    },
                                                  );
                                                  controller.itemCart--;
                                                  controller.update([
                                                    'cartList',
                                                  ]);
                                                },
                                                child: Icon(
                                                  Icons.close_rounded,
                                                  size: 19,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          CustomText(
                                            "Elegant Full Length Strapless Jumpsuit",
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.textColor,
                                            maxLines: 3,
                                          ),
                                          const SizedBox(height: 5),
                                          Row(
                                            children: [
                                              CustomText(
                                                "${L10Helper.of(context).size}: L",
                                                fontWeight: FontWeight.w500,
                                                fontSize: 13,
                                              ),
                                              const SizedBox(width: 19),
                                              CustomText(
                                                "${L10Helper.of(context).qty}:",
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              const SizedBox(width: 5),
                                              Container(
                                                width: 48,
                                                height: 19,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: AppColors
                                                        .lightBorderColorColor,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    const Icon(
                                                      Icons.add,
                                                      size: 10,
                                                    ),
                                                    CustomText(
                                                      "1",
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                    const Icon(
                                                      Icons.remove,
                                                      size: 10,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              CustomText(
                                                "Rp890.000",
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              SizedBox(width: 9),
                                              CustomText(
                                                "Rp890.000",
                                                fontSize: 12,
                                                color: Color(0xFF8B8989),
                                                textDecoration:
                                                    TextDecoration.lineThrough,

                                                fontWeight: FontWeight.w500,
                                              ),
                                              const SizedBox(width: 5),
                                              Container(
                                                height: 18,
                                                width: 44,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  color: AppColors.themeColor,
                                                ),
                                                child: Center(
                                                  child: CustomText(
                                                    "40%",
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors.whiteColor,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 5),
                                          Container(
                                            height: 28,
                                            width: 140,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                              color: AppColors.lightBgColor,
                                            ),
                                            child: Center(
                                              child: CustomText(
                                                "Potential 2000 Points",
                                                fontSize: 11,
                                                fontWeight: FontWeight.w500,
                                                color: const Color(0xFFD2AC16),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            separatorBuilder:
                                (BuildContext context, int index) {
                                  return const Divider(
                                    color: AppColors.dividerColor,
                                  );
                                },
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 7),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.whiteColor,
                    border: Border.all(color: AppColors.lightBorderColorColor),
                    // boxShadow: [
                    //   BoxShadow(
                    //     offset: Offset(0, 1),
                    //     color: const Color(0xFFEEECEC),
                    //     spreadRadius: 1,
                    //     blurRadius: 1,
                    //   )
                    // ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CustomText(
                            L10Helper.of(context).priceDetails,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            " (4 ${L10Helper.of(context).items})",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      priceRow(
                        title: L10Helper.of(context).totalPrice,
                        price: "Rp. 2.780.000",
                        valuecolor: AppColors.blackColor,
                      ),
                      SizedBox(height: 10),
                      priceRow(
                        title: L10Helper.of(context).discount,
                        price: "- Rp. 300.000 ",
                      ),
                      SizedBox(height: 10),
                      priceRow(
                        title: L10Helper.of(context).couponApplied,
                        price: "- Rp. 400.000 ",
                      ),
                      SizedBox(height: 10),
                      priceRow(
                        title: L10Helper.of(context).couponDiscount,
                        price: "- Rp. 30.000 ",
                      ),
                      SizedBox(height: 10),
                      Divider(color: AppColors.dividerColor),
                      SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            L10Helper.of(context).totalAmount,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                          CustomText(
                            "Rp. 1.050.000 ",
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
                SizedBox(height: 28),

                /// empty cart screen
                // emptyCart(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: titleAndViewAll(
                    title: L10Helper.of(context).youMayAlsoLike,
                    function: () {},
                    isSubTitle: false,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 343,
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
                const SizedBox(height: 20),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 5),
                //   child: titleAndViewAll(
                //     title: L10Helper.of(context).recentlyViewed,
                //     function: () {},
                //     isSubTitle: false,
                //   ),
                // ),
                // const SizedBox(height: 10),
                // SizedBox(
                //   height: 337,
                //   child: ListView.separated(
                //     separatorBuilder: (context, index) {
                //       return SizedBox(width: 12);
                //     },
                //     shrinkWrap: true,
                //     itemCount: 5,
                //     scrollDirection: Axis.horizontal,
                //     itemBuilder: (context, index) {
                //       return productCard(index, 5);
                //     },
                //   ),
                // ),
                SizedBox(height: 200),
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
          height: 337,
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

  Widget emptyCart() {
    return Column(
      children: [
        SizedBox(height: 10.h),
        Center(child: Image.asset(AppAssets.emptyCart, height: 100)),
        const SizedBox(height: 16),
        CustomText(
          L10Helper.of(context).whyISYour,
          color: AppColors.blackColor,
          fontWeight: FontWeight.w500,
          fontSize: 20,
        ),
        const SizedBox(height: 12),
        CustomText(
          L10Helper.of(context).addSomeItems,
          fontSize: 14,
          fontWeight: FontWeight.w300,
          maxLines: 3,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10.h),
      ],
    );
  }

  Widget checkOutDetail() {
    return Container(
      // height: 194,
      constraints: BoxConstraints(minHeight: 150,maxHeight: 240),
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 25),
      width: Get.width,
      color: AppColors.whiteColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 48,
            padding: EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppColors.lightBorderColorColor),
            ),
            child: Center(
              child: Row(
                children: [
                  Image.asset(AppAssets.coupons, height: 22),
                  SizedBox(width: 11),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.bottomSheet(
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 32,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.lightBgColor,

                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(22),
                                topLeft: Radius.circular(22),
                              ),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      L10Helper.of(
                                        context,
                                      ).applyCouponsToPurchase,
                                      fontSize: 5.w,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    InkWell(
                                      splashColor: AppColors.transparentColor,
                                      hoverColor: AppColors.transparentColor,
                                      focusColor: AppColors.transparentColor,
                                      highlightColor:
                                          AppColors.transparentColor,
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: Image.asset(
                                        AppAssets.closeIcon,
                                        height: 13,
                                        color: AppColors.darkTextColor,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16),
                                couponCard(),
                                SizedBox(height: 16),
                                couponCard(),
                              ],
                            ),
                          ),
                        );
                      },
                      child: CustomText(
                        L10Helper.of(context).applyOrViewCoupons,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Image.asset(AppAssets.arrowNext, height: 22),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.check_box_outline_blank_rounded,
                size: 20,
                color: AppColors.textColor,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      child: Theme(
                        data: Theme.of(context).copyWith(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          dividerColor: Colors.transparent,

                        ),
                        child: CustomExpansionTile(
                          // tilePadding: EdgeInsets.zero, // Removes outer padding
                          // backgroundColor: AppColors.transparentColor,
                          // iconColor: AppColors.blackColor,
                          // initiallyExpanded: true,
                          // minTileHeight: 30,
                          // trailing: SizedBox(width: 0,),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                L10Helper.of(context).totalAmount,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: AppColors.blackColor,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CustomText(
                                    "Rp 1.850.000 ",
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),

                                ],
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    L10Helper.of(context).totalDiscount,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 20),
                                    child: CustomText(
                                      "- Rp 102.50",
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.themeColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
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
          SizedBox(height: 15,),
          CustomButton(
            text: L10Helper.of(context).proceedToCheckOut,
            onPressed: () {
              Get.to(() => CheckOutScreen());
            },
          ),
        ],
      ),
    );
  }

  Widget couponCard() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFfE0E0E0)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/static/img_coupon_body_shop.png",
                    height: 32,
                    width: 32,
                  ),
                  SizedBox(width: 11),
                  CustomText(
                    "Extra 10% off",
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              CustomText(
                "On The Body Shop",
                fontWeight: FontWeight.w300,
                fontSize: 12,
              ),
            ],
          ),
          SizedBox(height: 7),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 22,
                width: 110,
                decoration: BoxDecoration(
                  color: AppColors.themeColor,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Center(
                  child: CustomText(
                    "Expires in 7 Days!",
                    fontSize: 12,
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              CustomText(
                "Min. purchase Rp 100.000",
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            height: 30,
            child: Stack(
              children: [
                Container(
                  height: 30,
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 6),
                  decoration: BoxDecoration(color: Color(0xFFF9E9EB)),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          "THEBODYSHOP10",
                          color: Color(0xFF333333),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        CustomText(
                          L10Helper.of(context).apply,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.themeColor,
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: Radius.circular(0),
                      dashPattern: [9, 4],
                      strokeWidth: 1,
                      color: Color(0xFFF0CBCF),
                    ),
                    child: Container(
                      height: 24,
                      decoration: BoxDecoration(color: Colors.transparent),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 7),
          Row(
            children: [
              SizedBox(width: 2),
              CustomText("T&C", fontWeight: FontWeight.w500, fontSize: 12),
              SizedBox(width: 10),
              Image.asset(AppAssets.arrowNext, height: 22),
            ],
          ),
        ],
      ),
    );
  }

  Widget priceRow({String? title, String? price, Color? valuecolor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          title,
          fontWeight: FontWeight.w400,
          fontSize: 14,
          color: AppColors.textColor,
        ),
        CustomText(
          price,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: valuecolor ?? Color(0xFFEB3045),
        ),
      ],
    );
  }
}
