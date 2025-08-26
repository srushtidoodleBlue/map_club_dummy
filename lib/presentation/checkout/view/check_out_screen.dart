import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/common_widget.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../controller/checkout_controller.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  CheckoutController controller = Get.put(CheckoutController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        title: L10Helper.of(context).checkOut,
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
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
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      dividerColor: Colors.transparent,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        backgroundColor: AppColors.transparentColor,
                        iconColor: AppColors.blackColor,
                        title: Row(
                          children: [
                            CustomText(
                              L10Helper.of(context).orderSummary,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                            SizedBox(
                              width: 22,
                            ),
                            Container(
                              height: 27,
                              width: 74,
                              decoration: BoxDecoration(
                                color: AppColors.lightRedColor,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: CustomText(
                                  "2 Items",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.themeColor,
                                ),
                              ),
                            )
                          ],
                        ),
                        children: [
                          ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return productData();
                              },
                              separatorBuilder: (context, index) {
                                return Divider();
                              },
                              itemCount: 4)
                        ],
                        onExpansionChanged: (expanded) {
                          // categoryController.subCatList[index]['expand'] =
                          //     expanded;
                          // categoryController.update(['expand']);

                          print('expand...............$expanded');
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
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
                          )
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      priceRow(
                          title: L10Helper.of(context).totalPrice,
                          price: "Rp. 2.780.000",
                          valuecolor: AppColors.blackColor),
                      SizedBox(
                        height: 10,
                      ),
                      priceRow(
                        title: L10Helper.of(context).discount,
                        price: "- Rp. 300.000 ",
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      priceRow(
                        title: L10Helper.of(context).couponApplied,
                        price: "- Rp. 400.000 ",
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      priceRow(
                        title: L10Helper.of(context).couponDiscount,
                        price: "- Rp. 30.000 ",
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Divider(
                        color: AppColors.dividerColor,
                      ),
                      SizedBox(
                        height: 18,
                      ),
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
                      SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                addressBox(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      SizedBox(height: 12),
                      titleAndViewAll(
                          title: L10Helper.of(context).youMayAlsoLike,
                          function: () {},
                          isSubTitle: false),
                      const SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 280,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: 5,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return productCard(index);
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      titleAndViewAll(
                          title: L10Helper.of(context).recentlyViewed,
                          function: () {},
                          isSubTitle: false),
                      const SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 280,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: 5,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return productCard(index);
                          },
                        ),
                      ),
                      SizedBox(
                        height: 23,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  productData() {
    return Container(
      child: Row(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.asset(
                "assets/static/img_product.png",
                height: 65,
                width: 48,
                fit: BoxFit.cover,
              )),
          SizedBox(
            width: 12,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(
                      AppAssets.store,
                      height: 18,
                    ),
                    SizedBox(
                      width: 6,
                    ),
                    CustomText(
                      "MANGO",
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppColors.textColor,
                    )
                  ],
                ),
                SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      "Mango",
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    Image.asset(
                      AppAssets.close1,
                      height: 18,
                    ),
                  ],
                ),
                SizedBox(
                  height: 8,
                ),
                CustomText(
                  "Elegant Full Length Strapless Jumpsuit",
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    CustomText(
                      "Size: L",
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                    SizedBox(
                      width: 19,
                    ),
                    CustomText(
                      "Qty: 1",
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    CustomText(
                      "Rp890.000",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Container(
                      height: 18,
                      width: 40,
                      decoration: BoxDecoration(
                          color: AppColors.lightRedColor,
                          borderRadius: BorderRadius.circular(4)),
                      child: Center(
                        child: CustomText(
                          "40%",
                          fontSize: 12,
                          color: AppColors.themeColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 9,
                ),
                Container(
                  height: 28,
                  width: 155,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: const Color(0xFFFDF9EB)),
                  child: Center(
                    child: CustomText(
                      "2,000 MAPCLUB Points",
                      fontSize: 12,
                      color: const Color(0xFFD2AC16),
                    ),
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    Image.asset(
                      AppAssets.unCheckBox,
                      height: 18,
                    ),
                    SizedBox(
                      width: 9,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          L10Helper.of(context).productInsurance,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: AppColors.textColor,
                        ),
                        CustomText(
                          L10Helper.of(context).daysProtection,
                          fontWeight: FontWeight.w500,
                          fontSize: 8,
                          color: AppColors.textColor,
                        ),
                      ],
                    ),
                    Spacer(),
                    CustomText(
                      L10Helper.of(context).info,
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                      textDecoration: TextDecoration.underline,
                    )
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
              ],
            ),
          )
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
          color: valuecolor ?? AppColors.themeColor,
        )
      ],
    );
  }

  Widget addressBox() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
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
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          dividerColor: Colors.transparent,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            backgroundColor: AppColors.transparentColor,
            iconColor: AppColors.blackColor,
            childrenPadding: EdgeInsets.zero,
            initiallyExpanded: true,
            minTileHeight: 10,
            title: Container(
              height: 20,
              // color: AppColors.dividerColor,
              child: Align(
                alignment: Alignment.centerLeft,
                child: CustomText(
                  L10Helper.of(context).selectDeliveryAddress,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 16,
                  ),
                  CustomText(
                    L10Helper.of(context).recommended,
                    fontSize: 14,
                    color: AppColors.darkTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Image.asset(
                        AppAssets.radioUnSelect,
                        height: 20,
                      ),
                      SizedBox(
                        width: 9,
                      ),
                      Image.asset(
                        AppAssets.addressLocation,
                        height: 36,
                      ),
                      SizedBox(
                        width: 6,
                      ),
                      CustomText(
                        L10Helper.of(context).deliverToSelectedAddress,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      )
                    ],
                  ),
                  SizedBox(
                    height: 13,
                  ),
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border:
                            Border.all(color: AppColors.lightBorderColorColor)),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CustomText(
                                    "Dewi Muria Agung",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  SizedBox(
                                    width: 12,
                                  ),
                                  CustomText("Default"),
                                ],
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              CustomText(
                                "Apartment 210, Tower 1, Puri...)",
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        CustomButton(
                          width: 96,
                          text: L10Helper.of(context).change,
                          onPressed: () {},
                          color: AppColors.whiteColor,
                          borderColor: AppColors.themeColor,
                          textColor: AppColors.themeColor,
                          isBorder: true,
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  CustomText(
                    L10Helper.of(context).moreWaysToDeliver,
                    color: AppColors.darkTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 5,),
                  Row(
                    children: [
                      Image.asset(
                        AppAssets.radioUnSelect,
                        height: 20,
                      ),
                      SizedBox(
                        width: 9,
                      ),
                      Image.asset(
                        AppAssets.addressLocation,
                        height: 36,
                      ),
                      SizedBox(
                        width: 6,
                      ),
                      CustomText(
                        L10Helper.of(context).pickUpAtStore,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      )
                    ],
                  ),
                  SizedBox(height: 16,),
                  CustomButton(text: L10Helper.of(context).proceedToPayment, onPressed:(){})

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget productCard(int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5, top: 5),
      child: Container(
        width: 180,
        height: 176,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Container(
          decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                    color: AppColors.shadowColor,
                    offset: Offset(0, 0),
                    blurRadius: 3,
                    spreadRadius: 2)
              ],
              borderRadius: BorderRadius.circular(15),
              color: AppColors.whiteColor),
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
                          color: AppColors.plpBg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                              color: AppColors.lightRedColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(5),
                                bottomRight: Radius.circular(5),
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 7),
                            child: CustomText(
                              controller.productList[index]['labelText'],
                              textAlign: TextAlign.center,
                              color: context.theme.primaryColor,
                              fontSize: 7.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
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
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 5, bottom: 5),
                        child: Container(
                          height: 32,
                          width: 32,
                          decoration:  BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.whiteColor,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.shadowColor,
                                  blurRadius: 2,
                                  offset: Offset(0, 3),
                                )
                              ]),
                          child: Icon(Icons.add,
                              color: context.theme.primaryColor),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 4,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7),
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
                    const SizedBox(
                      height: 5,
                    ),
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
                    const SizedBox(
                      height: 3,
                    ),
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
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        CustomText(
                          "Rp" + controller.productList[index]['price'],
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 0),
                          decoration: BoxDecoration(
                            color: context.theme.primaryColor,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: CustomText(
                            "${controller.productList[index]['discount']}%",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.whiteColor,
                          ),
                        )
                      ],
                    ),
                    CustomText(
                      "Rp" + controller.productList[index]['price'],
                      textDecoration: TextDecoration.lineThrough,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: const Color(0xFF8B8989),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 4,
              )
            ],
          ),
        ),
      ),
    );
  }
}
