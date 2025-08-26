import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/select_country_controller.dart';
import '../../../utiles/validator.dart';
import '../../../widgets/common_cached_network.dart';
import '../../../widgets/custom_function.dart';
import '../controller/transfer_points_controller.dart';

class TransferPointsScreen extends StatefulWidget {
  const TransferPointsScreen({super.key});

  @override
  State<TransferPointsScreen> createState() => _TransferPointsScreenState();
}

class _TransferPointsScreenState extends State<TransferPointsScreen> {
  TransferPointsController controller = Get.put(TransferPointsController());
  SelectCountryController selectController = Get.put(SelectCountryController());
  int counterText = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.selectedCountry = selectController.allCountryData
          .where((ele) => ele.countryPrefix == "91")
          .first;
      selectController.selectedCountryData = controller.selectedCountry;
      controller.update(['changeCountry']);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        title: L10Helper.of(context).sendMapClubGiftPoint,
      ),
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      L10Helper.of(context).recipent,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      height: 44,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: GetBuilder<TransferPointsController>(
                          id: 'selectLabel',
                          builder: (controller) {
                            return Row(
                              children: [
                                InkWell(
                                  focusColor: AppColors.transparentColor,
                                  splashColor: AppColors.transparentColor,
                                  onTap: () {
                                    controller.selectedLabel = "Birthday Gift";
                                    controller.update(['selectLabel']);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 22,
                                    ),
                                    height: 44,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(22),
                                      border: Border.all(
                                        color:
                                            (controller.selectedLabel ==
                                                "Birthday Gift")
                                            ? AppColors.themeColor
                                            : AppColors.lightBorderColorColor,
                                      ),
                                    ),
                                    child: Center(
                                      child: CustomText(
                                        "Birthday Gift",
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                InkWell(
                                  focusColor: AppColors.transparentColor,
                                  splashColor: AppColors.transparentColor,

                                  onTap: () {
                                    controller.selectedLabel =
                                        "Anniversary Gift";
                                    controller.update(['selectLabel']);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 22,
                                    ),
                                    height: 44,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(22),
                                      border: Border.all(
                                        color:
                                            (controller.selectedLabel ==
                                                "Anniversary Gift")
                                            ? AppColors.themeColor
                                            : AppColors.lightBorderColorColor,
                                      ),
                                    ),
                                    child: Center(
                                      child: CustomText(
                                        "Anniversary Gift",
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      height: 195,
                      width: Get.width,

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          "assets/static/img_birthday.png",
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    CustomTextField(
                      controller.nameController,
                      fillColor: AppColors.transparentColor,
                      isFilled: true,
                      validator: (val) => AppValidators.emptyValidation(
                        controller.nameController.text,
                        L10Helper.of(context).name,
                      ),
                      hintText: L10Helper.of(context).name,
                    ),
                    SizedBox(height: 12),
                    // CustomTextField(
                    //   controller.phoneNoController,
                    //   keyName: 'txt_field_log_mobile',
                    //   isLabel: true,
                    //   // topPadding: 13,
                    //   keyboardType: TextInputType.phone,
                    //   validator: (val) => AppValidators.validateMobile(
                    //     value: controller.phoneNoController.text ?? '',
                    //     countryCode: controller.selectedCountry!.countryCode,
                    //   ),
                    //   prefixIcon: GestureDetector(
                    //     onTap: () {
                    //       hideKeyboard(context);
                    //       selectController.selectCountryDialog(
                    //         selectedCountry: controller.selectedCountry,
                    //         onSelectCountry: (val) {
                    //           controller.selectedCountry = val;
                    //           print(
                    //             'val....${controller.selectedCountry!.countryCode}',
                    //           );
                    //           controller.update(['changeCountry']);
                    //         },
                    //       );
                    //     },
                    //     child: Padding(
                    //       padding: const EdgeInsets.symmetric(
                    //         vertical: 8,
                    //         horizontal: 9,
                    //       ),
                    //       child: GetBuilder<TransferPointsController>(
                    //         id: 'changeCountry',
                    //         builder: (controller) {
                    //           print(
                    //             'cont... ${controller.selectedCountry!.countryCode}',
                    //           );
                    //           return Container(
                    //             padding: const EdgeInsets.symmetric(
                    //               horizontal: 6,
                    //               vertical: 5,
                    //             ),
                    //             decoration: BoxDecoration(
                    //               color: AppColors.selectedBgColor,
                    //               borderRadius: BorderRadius.circular(4),
                    //             ),
                    //             constraints: const BoxConstraints(
                    //               maxWidth: 100,
                    //               minWidth: 40,
                    //             ),
                    //             height: 24,
                    //             child: Row(
                    //               mainAxisSize: MainAxisSize.min,
                    //               mainAxisAlignment: MainAxisAlignment.end,
                    //               children: [
                    //                 SizedBox(
                    //                   width: 22,
                    //                   child: CustomCachedNetwork(
                    //                     imageUrl: controller
                    //                         .selectedCountry!
                    //                         .countryFlag!,
                    //                     key: ValueKey(
                    //                       controller
                    //                           .selectedCountry!
                    //                           .countryFlag!,
                    //                     ),
                    //                   ),
                    //                 ),
                    //                 const SizedBox(width: 4),
                    //                 CustomText(
                    //                   "+${controller.selectedCountry!.countryPrefix}",
                    //                   color: context
                    //                       .theme
                    //                       .textTheme
                    //                       .titleLarge!
                    //                       .color,
                    //                   fontSize: 11,
                    //                   fontWeight: FontWeight.w400,
                    //                 ),
                    //                 const SizedBox(width: 4),
                    //                 const Icon(
                    //                   Icons.keyboard_arrow_down_rounded,
                    //                   color: AppColors.blackColor,
                    //                   size: 18,
                    //                 ),
                    //               ],
                    //             ),
                    //           );
                    //         },
                    //       ),
                    //     ),
                    //   ),
                    //   labelText: L10Helper.of(context).mobileNo,
                    //   hintText: L10Helper.of(context).enterYourMobile,
                    //   suffixIcon: Image.asset(AppAssets.contactData),
                    // ),
                    SizedBox(height: 0),
                    CustomTextField(
                      controller.phoneNoController,
                      keyName: 'txt_field_log_mobile',
                      isLabel: false,
                      fillColor: AppColors.transparentColor,

                      // topPadding: 13,
                      keyboardType: TextInputType.phone,
                      validator: (val) => AppValidators.validateMobile(
                        value: controller.phoneNoController.text ?? '',
                        countryCode: controller.selectedCountry!.countryCode,
                      ),
                      prefixIcon: GestureDetector(
                        onTap: () {
                          hideKeyboard(context);
                          selectController.selectCountryDialog(
                            selectedCountry: controller.selectedCountry,
                            onSelectCountry: (val) {
                              controller.selectedCountry = val;
                              print(
                                'val....${controller.selectedCountry!.countryCode}',
                              );
                              controller.update(['changeCountry']);
                            },
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 9,
                          ),
                          child: GetBuilder<TransferPointsController>(
                            id: 'changeCountry',
                            builder: (controller) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.selectedBgColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                constraints: const BoxConstraints(
                                  maxWidth: 100,
                                  minWidth: 40,
                                ),
                                height: 24,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SizedBox(
                                      width: 22,
                                      child: CustomCachedNetwork(
                                        imageUrl:
                                            controller
                                                .selectedCountry
                                                ?.countryFlag ??
                                            '',
                                        key: ValueKey(
                                          controller
                                                  .selectedCountry
                                                  ?.countryFlag ??
                                              '',
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    CustomText(
                                      "+${controller.selectedCountry?.countryPrefix ?? ''}",
                                      color: context
                                          .theme
                                          .textTheme
                                          .titleLarge!
                                          .color,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    const SizedBox(width: 4),
                                    const Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: AppColors.blackColor,
                                      size: 18,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 2,
                        ),
                        child: Image.asset(AppAssets.contactData, width: 25),
                      ),

                      labelText: L10Helper.of(context).mobileNo,
                      hintText: L10Helper.of(context).enterYourMobile,
                    ),
                    SizedBox(height: 10),
                    CustomText(
                      L10Helper.of(context).remainingPoint + "0",
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      color: AppColors.blackColor,
                    ),
                    SizedBox(height: 12),

                    CustomTextField(
                      controller.amountController,
                      fillColor: Color(0xFFE7E7E7),
                      readOnly: true,
                      isLabel: false,
                      hintText: L10Helper.of(context).amount,
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: CustomText(
                          L10Helper.of(context).useAll,
                          textDecoration: TextDecoration.underline,
                          color: AppColors.textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    FormField<String>(
                      autovalidateMode: AutovalidateMode.onUnfocus,
                      validator: (val) => AppValidators.emptyValidation(
                        val,
                        L10Helper.of(context).personalMessage,
                      ),
                      builder: (FormFieldState<String> field) {
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: field.hasError
                                  ? AppColors.errorColor
                                  : AppColors.borderColor,
                              width: field.hasError ? 1 : 1.0,
                            ),
                          ),
                          child: Column(
                            children: [
                              TextField(
                                controller: controller.personalMessage,
                                maxLines: 7,
                                maxLength: 120,
                                onChanged: (val) {
                                  counterText = val.length;
                                  controller.update(['counter']);
                                },
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 11.sp,
                                  color: AppColors.textColor,
                                ),
                                decoration: InputDecoration(
                                  counterText: "",
                                  counter: Container(height: 0),
                                  hintStyle: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 11.sp,
                                    color: AppColors.textColor,
                                  ),
                                  hintText: L10Helper.of(
                                    context,
                                  ).personalMessage,
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  // border: OutlineInputBorder(
                                  //   borderRadius: BorderRadius.circular(5),
                                  //   borderSide: BorderSide(color: AppColors.borderColor),
                                  // ),
                                  // enabledBorder: OutlineInputBorder(
                                  //   borderRadius: BorderRadius.circular(5),
                                  //   borderSide: BorderSide(color: AppColors.borderColor),
                                  // ),
                                  // focusedBorder: OutlineInputBorder(
                                  //   borderRadius: BorderRadius.circular(5),
                                  //   borderSide: BorderSide(color: AppColors.borderColor),
                                  // ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: GetBuilder<TransferPointsController>(
                                    id: "counter",
                                    builder: (controller) {
                                      return CustomText(
                                        "${counterText}/120",
                                        color: AppColors.hintColor,
                                        fontWeight: FontWeight.w300,
                                        fontSize: 14,
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 0),
                  ],
                ),
              ),
              Container(
                // height: 60,
                padding: EdgeInsets.symmetric(horizontal: 19, vertical: 9),
                decoration: BoxDecoration(color: Color(0xFFE7E7E7)),
                child: Center(
                  child: CustomText(
                    L10Helper.of(context).pleaseCompleteAllFields,
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkTextColor,
                    maxLines: 3,
                    fontSize: 13.5,
                  ),
                ),
              ),
              SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: CustomButton(
                  text: "+ ${L10Helper.of(context).addNewRecipent}",
                  onPressed: () {},
                  radius: 10,
                  borderColor: AppColors.borderColor,
                  height: 50,
                  textColor: AppColors.textColor,
                  isBorder: true,
                  color: AppColors.transparentColor,
                ),
              ),
              SizedBox(height: 12),
              Container(
                height: 48,
                margin: EdgeInsets.symmetric(horizontal: 30),
                decoration: BoxDecoration(
                  color: Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AppAssets.bag,
                      color: AppColors.textColor,
                      height: 20,
                      width: 20,
                    ),
                    SizedBox(width: 6),
                    CustomText(
                      L10Helper.of(context).continue1,
                      color: AppColors.textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
