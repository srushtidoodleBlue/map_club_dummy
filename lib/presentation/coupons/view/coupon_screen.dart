import 'dart:developer';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/coupons/controller/coupons_controller.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/show_toast.dart';

import '../../../utiles/assets.dart';
import '../../../widgets/custom_text_widget.dart';

class CouponScreen extends StatefulWidget {
  const CouponScreen({super.key});

  @override
  State<CouponScreen> createState() => _CouponScreenState();
}

class _CouponScreenState extends State<CouponScreen> {
  CouponsController controller = Get.put(CouponsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).availableCoupons),
      backgroundColor: AppColors.lightBgColor,
      body: Container(
        child: Padding(
          padding: const EdgeInsets.only(top: 15),
          child: GetBuilder<CouponsController>(
            id: 'couponList',
            builder: (controller) {
              return ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(height: 16);
                },
                shrinkWrap: true,
                itemCount: controller.coupons.length,
                itemBuilder: (context, index) {
                  return couponCard(index);
                },
              );
            }
          ),
        ),
      ),
    );
  }

  Widget couponCard(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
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
              height: 33,
              child: Stack(
                children: [
                  Center(
                    child: Container(
                      height: 33,
                      decoration: BoxDecoration(color:  Color(0xFFF9E9EB)),
                      child: DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          radius: Radius.circular(0),
                          dashPattern: [9, 4],
                          strokeWidth: 1,
                          color: Color(0xFFF0CBCF),
                        ),
                        child: Container(
                          height: 24,
                          decoration: BoxDecoration(color:  Color(0xFFF9E9EB)),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 33,
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 6),
                  //  decoration: BoxDecoration(color: Color(0xFFF9E9EB)),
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
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Visibility(
                                visible: controller.coupons[index]['isCollected'],
                                child: Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: Image.asset(AppAssets.checkRound,height: 14,),
                              ),),
                              InkWell(
                                onTap: (){
                                  showToast(0,msg: L10Helper.of(context).couponAddedToYourList,context: context);
                                  controller.coupons[index]['isCollected']=true;
                                  controller.update(['couponList']);
                                },
                                child: CustomText(
                                  (controller.coupons[index]['isCollected'])
                                      ? L10Helper.of(context).collected
                                      : L10Helper.of(context).collect,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: (controller.coupons[index]['isCollected'])?AppColors.green:AppColors.themeColor,
                                ),
                              ),
                            ],
                          ),
                        ],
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
      ),
    );
  }
}
