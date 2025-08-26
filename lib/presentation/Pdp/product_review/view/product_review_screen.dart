import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

import 'package:sizer/sizer.dart';
import '../../../../common_controller/localization_helper.dart';
import '../../../../utiles/assets.dart';
import '../../../../utiles/colors.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_text_widget.dart';
import '../controller/product_review_controller.dart';

class ProductReviewScreen extends StatefulWidget {
  const ProductReviewScreen({super.key});

  @override
  State<ProductReviewScreen> createState() => _ProductReviewScreenState();
}

class _ProductReviewScreenState extends State<ProductReviewScreen> {
  ProductReviewController controller = Get.put(ProductReviewController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        height: 55,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: CustomButton(
                text: L10Helper.of(context).submit,
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
      appBar: BackArrowAppBar(title: L10Helper.of(context).productReview),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      CustomText(
                        L10Helper.of(context).howWasYourExperience,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 20),
                      RatingBar(
                        itemPadding: const EdgeInsets.symmetric(horizontal: 8),
                        itemSize: 28,

                        ratingWidget: RatingWidget(

                          full: Image.asset(
                            AppAssets.rate,
                            height: 38,
                            color: AppColors.ratingColor,
                          ),
                          half: Image.asset(AppAssets.reviewStar, height: 38),
                          empty: Image.asset(AppAssets.emptyStar, height: 38),
                        ),
                        allowHalfRating: false,
                        initialRating: 4,
                        onRatingUpdate: (rating) {},
                        itemCount: 5,
                      ),
                      const SizedBox(height: 20),
                      CustomText(
                        L10Helper.of(context).writeAReview,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        maxLines: 5,
                        decoration: InputDecoration(
                          hintText: L10Helper.of(context).comments,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide: BorderSide(
                              color: AppColors.lightBorderColorColor,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide: BorderSide(color: AppColors.themeColor),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide: BorderSide(
                              color: AppColors.lightBorderColorColor,
                            ),
                          ),
                          hintStyle: const TextStyle(
                            fontSize: 14,
                            color: AppColors.hintColor,
                            fontWeight: FontWeight.w400,
                          ),
                          fillColor: AppColors.whiteColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomText(
                        L10Helper.of(context).mediaUpload,
                        fontSize: 16,
                      ),
                      const SizedBox(height: 8),
                      CustomText(
                        L10Helper.of(context).addYourDocuments,
                        fontSize: 12,
                        maxLines: 3,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF6D6D6D),
                      ),
                      SizedBox(height: 8),
                      GetBuilder<ProductReviewController>(
                        id: 'image',
                        builder: (controller) {
                          return Stack(
                            children: [
                              (controller.file != null)
                                  ? Container(
                                      height: 180,
                                      width: Get.width,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color:
                                              AppColors.lightBorderColorColor,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.file(
                                          File(controller.file!.path),
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    )
                                  : DottedBorder(
                                      options: RoundedRectDottedBorderOptions(
                                        radius: Radius.circular(10),
                                        dashPattern: [12, 10],
                                        strokeWidth: 1,
                                        color: AppColors.textColor,
                                        padding: EdgeInsets.all(6),
                                      ),
                                      // borderType: BorderType.RRect,
                                      // color: AppColors.textColor,
                                      // dashPattern: [12, 10],
                                      // [dash length, space length]
                                      // radius: const Radius.circular(10),
                                      // padding: const EdgeInsets.all(6),
                                      child: Container(
                                        height: 191,
                                        width: Get.width,
                                        decoration: const BoxDecoration(
                                          color: AppColors.transparentColor,
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            // const SizedBox(height: 10),
                                            Image.asset(
                                              AppAssets.cloud,
                                              height: 45,
                                            ),
                                            const SizedBox(height: 10),
                                            CustomText(
                                              L10Helper.of(
                                                context,
                                              ).chooseAFileOr,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            const SizedBox(height: 15),
                                            CustomText(
                                              L10Helper.of(context).jpegPngAnd,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.hintColor,
                                            ),
                                            const SizedBox(height: 15),
                                            Container(
                                              width: 201,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Divider(
                                                      color: Color(0xFFE7E7E7),
                                                    ),
                                                  ),
                                                  SizedBox(width: 12,),
                                                  CustomText(
                                                    L10Helper.of(context).or,
                                                    color: Color(0xFF6D6D6D),
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                  SizedBox(width: 12,),
                                                  Expanded(
                                                    child: Divider(
                                                      color: Color(0xFFE7E7E7),
                                                    ),
                                                  ),

                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 10,),
                                            Container(
                                              width: 109,
                                              height: 32,
                                              child: CustomButton(
                                                text: L10Helper.of(
                                                  context,
                                                ).browsFile,
                                                onPressed: () {
                                                  controller.pickFile();
                                                },
                                                color: AppColors.whiteColor,
                                                isBorder: true,
                                                borderWidth: 2,
                                                fontSize: 12,
                                                borderColor:
                                                    AppColors.themeColor,
                                                fontWeight: FontWeight.w500,
                                                textColor: const Color(
                                                  0xFF54575C,
                                                ),
                                              ),
                                            ),

                                          ],
                                        ),
                                      ),
                                    ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 8,),
                      CustomText(L10Helper.of(context).onlySupportJPG,fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xFF6D6D6D),)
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
