import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

import '../../../const/local_storage_constant.dart';
import '../../../main.dart';
import '../../../utiles/assets.dart';
import '../../cart/view/cart_screen.dart';

class OrderCancelledScreen extends StatefulWidget {
  const OrderCancelledScreen({super.key});

  @override
  State<OrderCancelledScreen> createState() => _OrderCancelledScreenState();
}

class _OrderCancelledScreenState extends State<OrderCancelledScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        isUserName: true,

        isCart: false,
        isLike: false,
        isScanner: false,

        action: [
          GestureDetector(
            onTap: () {
              openBardCodeSheet(context);
            },
            child: Image.asset(AppAssets.scanner, height: 25),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              Get.to(() => const CartScreen());
            },
            child: Image.asset(AppAssets.cart, height: 25),
          ),
          Visibility(
            visible: localStorage.read(LocalStorageConstant.isLogin) ?? false,
            child: Row(
              children: [
                SizedBox(width: 10),
                Image.asset(AppAssets.icnChat, height: 22),
              ],
            ),
          ),
          SizedBox(width: 10),

          Image.asset(AppAssets.location, height: 25),
          const SizedBox(width: 15),
        ],
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "(Order No. 1221837278467234)",
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 14),
                Container(
                  height: 100,
                  padding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFE5E8),
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFDBDBDB)),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            L10Helper.of(context).orderCancellled,
                            fontWeight: FontWeight.w500,
                            color: AppColors.themeColor,

                            fontSize: 20,
                          ),
                          SizedBox(height: 8),
                          CustomText(
                            L10Helper.of(context).yourOrderHasBeen,
                            color: Color(0xFF0C2638),
                          ),
                        ],
                      ),
                      // SizedBox(width: 30,),
                      Image.asset(AppAssets.truck, width: 65),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFFE7E7E7)),
                  ),
                  child: Column(
                    children: [
                      orderDetailText(
                        L10Helper.of(context).orderStatus,
                        "Cancelled",
                      ),
                      SizedBox(height: 4),
                      orderDetailText(
                        L10Helper.of(context).orderTotal,
                        "Rp5,314 (1 Item)",
                      ),
                      SizedBox(height: 4),

                      orderDetailText(
                        L10Helper.of(context).creationTime,
                        "14 May 2025 16:56 WIB",
                      ),
                      SizedBox(height: 4),

                      orderDetailText(
                        L10Helper.of(context).shopBy,
                        "Mapclub Travel",
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(2),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadowColor,
                        offset: Offset(0, 0),
                        blurRadius: 3,
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.asset(
                          "assets/static/img_product_bg.png",
                          width: 72,
                          height: 98,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              "Mango",
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: 7),
                            CustomText(
                              "Elegant Full Length Strapless Jumpsuit",
                              color: AppColors.textColor,
                              fontSize: 12,
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                CustomText(
                                  "${L10Helper.of(context).size}: L",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(width: 18),
                                CustomText(
                                  "${L10Helper.of(context).qty}: 1",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                            SizedBox(height: 9),
                            CustomText(
                              "Rp890.000",
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        L10Helper.of(context).orderTotal,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                      CustomText(
                        "Rp5314.00",
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE64B32),
                        fontSize: 14,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 17),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Color(0xFFFBFAF6),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadowColor,
                        offset: Offset(0, 0),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        L10Helper.of(context).orderSummary,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                      SizedBox(height: 4),
                      Divider(color: Color(0xFFDBDBDB)),
                      SizedBox(height: 4),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            L10Helper.of(context).subTotal,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF0C2638),
                          ),

                          CustomText(
                            "Rp6.590.000",
                            color: Color(0xFF0C2638),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      SizedBox(height: 7),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            L10Helper.of(context).shippingFees,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF546671),
                          ),

                          CustomText(
                            "Rp242.000",
                            color: Color(0xFF546671),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            L10Helper.of(context).shippingDiscoount,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF546671),
                          ),

                          CustomText(
                            "-Rp200.000",
                            color: AppColors.themeColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            L10Helper.of(context).discount,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF546671),
                          ),

                          CustomText(
                            "-Rp200.000",
                            color: AppColors.themeColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CustomText(
                                L10Helper.of(context).total,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF4D5056),
                              ),
                              CustomText(
                                " (",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF4D5056),
                              ),
                              CustomText(
                                "${L10Helper.of(context).includingVal}",
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFFAAAAA9),
                              ),
                              CustomText(
                                ")",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF4D5056),
                              ),
                            ],
                          ),

                          CustomText(
                            "Rp200.000",
                            color: AppColors.blackColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        L10Helper.of(context).toBePaidWithJeniusPay,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF0C2638),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.lightBorderColorColor,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        L10Helper.of(context).deliveryDetails,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xFF0C2638),
                      ),
                      SizedBox(height: 5),
                      Divider(color: Color(0xFFDBDBDB)),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            "Dewi Muria Agung",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            "Office",
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      CustomText(
                        "Apartment 210, Tower 1, Puri Casablanca, Jl. Puri Casablanca No.1, RT.4/RW.12, Menteng Dalam, Kec. Tebet, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12870, Indonesia",
                        maxLines: 6,
                        fontWeight: FontWeight.w300,
                        color: AppColors.textColor,
                        fontSize: 13,
                      ),
                      SizedBox(height: 12),

                      Row(
                        children: [
                          CustomText(
                            "Mobile:",
                            maxLines: 6,
                            fontWeight: FontWeight.w300,
                            color: AppColors.textColor,
                            fontSize: 13,
                          ),
                          CustomText(
                            " +62 21 83799888",
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                            fontSize: 13,
                          ),
                        ],
                      ),
                      SizedBox(height: 12,)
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

  Widget orderDetailText(String title, String data) {
    return Row(
      children: [
        Container(
          width: 88,
          child: CustomText(
            title,
            color: AppColors.darkTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(width: 30),
        CustomText(
          data,
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: AppColors.blackColor,
        ),
      ],
    );
  }
}
