import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/address_book/controller/address_book_controller.dart';
import 'package:map_club_new/presentation/address_book/view/add_edit_address_screen.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/confirmation_dialog.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

import '../../../widgets/custom_button.dart';

class AddressBookScreen extends StatefulWidget {
  const AddressBookScreen({super.key});

  @override
  State<AddressBookScreen> createState() => _AddressBookScreenState();
}

class _AddressBookScreenState extends State<AddressBookScreen> {
  AddressBookController controller = Get.put(AddressBookController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBgColor,
      appBar: BackArrowAppBar(
        title: L10Helper.of(context).selectDeliveryAddress,
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              SizedBox(height: 32),
              GestureDetector(
                onTap: () {
                  Get.to(() => AddEditAddressScreen(isEdit: false,));
                },
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.lightBgColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border(
                      top: BorderSide(color: AppColors.unselectedColor),
                      bottom: BorderSide(color: AppColors.unselectedColor),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(AppAssets.map, height: 20),
                          SizedBox(width: 14),
                          CustomText(
                            L10Helper.of(context).addNewAddress,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      Icon(Icons.add, color: AppColors.blackColor, size: 20),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              Expanded(
                child: GetBuilder<AddressBookController>(
                  id: 'addressList',
                  builder: (controller) {
                    return ListView.separated(
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 16);
                      },
                      itemCount: controller.address.length,
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: (controller.address[index]['isDefault'])
                                ? Color(0xFFFFF3F4)
                                : AppColors.transparentColor,
                            borderRadius: BorderRadius.circular(8),

                            border: Border(
                              bottom: BorderSide(
                                color: AppColors.unselectedColor,
                              ),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      CustomText(
                                        "Dewi Muria Agung ",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      Visibility(
                                        visible: controller
                                            .address[index]['isDefault'],
                                        child: CustomText(
                                          L10Helper.of(context).defaults,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.themeColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  CustomText(
                                    controller.address[index]['type'],
                                    fontSize: 12,
                                    fontWeight: FontWeight.w300,
                                    color: AppColors.textColor,
                                  ),
                                ],
                              ),
                              SizedBox(height: 12),
                              CustomText(
                                "Apartment 210, Tower 1, Puri Casablanca, Jl. Puri Casablanca No.1,"
                                " RT.4/RW.12, Menteng Dalam, Kec. Tebet, Kota Jakarta Selatan, "
                                "Daerah Khusus Ibukota Jakarta 12870, Indonesia",
                                fontWeight: FontWeight.w300,
                                color: AppColors.textColor,
                                maxLines: 7,
                              ),
                              SizedBox(height: 12),
                              Row(
                                children: [
                                  CustomText(
                                    L10Helper.of(context).mobile,
                                    fontSize: 13,
                                    color: AppColors.textColor,
                                    fontWeight: FontWeight.w300,
                                  ),
                                  CustomText(
                                    " +62 21 83799888",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13,
                                    color: AppColors.textColor,
                                  ),
                                ],
                              ),
                              SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 22,
                                    ),
                                    height: 29,
                                    decoration: BoxDecoration(
                                      color: AppColors.whiteColor,
                                      border: Border.all(
                                        color: AppColors.themeColor,
                                      ),
                                      borderRadius: BorderRadius.circular(60),
                                    ),
                                    child: Center(
                                      child: CustomText(
                                        L10Helper.of(context).deliverHere,
                                        color: AppColors.themeColor,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: (){
                                          Get.to(()=>AddEditAddressScreen(isEdit: true,));
                                        },
                                        child: Container(
                                          width: 75,
                                          height: 29,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: AppColors.blackColor,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              60,
                                            ),
                                          ),
                                          child: Center(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Image.asset(
                                                  AppAssets.edit1,
                                                  width: 14,
                                                ),
                                                SizedBox(width: 8),
                                                CustomText(
                                                  L10Helper.of(context).edit,
                                                  color: AppColors.blackColor,
                                                  fontSize: 12,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      GestureDetector(
                                        onTap: () {
                                          Get.dialog(
                                            Dialog(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: AppColors.whiteColor,
                                                  borderRadius:
                                                      BorderRadius.circular(22),
                                                ),
                                                constraints: BoxConstraints(
                                                  maxHeight: 900,
                                                  minHeight: 200,
                                                ),

                                                child: Stack(
                                                  children: [
                                                    SizedBox(
                                                      height: 50,
                                                      width: 50,
                                                      child: Opacity(
                                                        opacity: 0.6,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                top: 5,
                                                                left: 6,
                                                              ),
                                                          child: Image.asset(
                                                            AppAssets
                                                                .dialogVector,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            horizontal: 20,
                                                            vertical: 24,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: AppColors
                                                            .transparentColor,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              22,
                                                            ),
                                                      ),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Align(
                                                            alignment: Alignment
                                                                .centerRight,
                                                            child: InkWell(
                                                              focusColor: AppColors
                                                                  .transparentColor,
                                                              highlightColor:
                                                                  AppColors
                                                                      .transparentColor,
                                                              splashColor: AppColors
                                                                  .transparentColor,
                                                              hoverColor: AppColors
                                                                  .transparentColor,
                                                              onTap: () {
                                                                Get.back();
                                                              },
                                                              child: Image.asset(
                                                                AppAssets
                                                                    .closeIcon,
                                                                color: AppColors
                                                                    .darkTextColor,
                                                                height: 12,
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(width: 20),
                                                          CustomText(
                                                            L10Helper.of(
                                                              context,
                                                            ).areYouSuretoDeleteThisAdd,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 19,
                                                            maxLines: 3,
                                                            color: AppColors
                                                                .blackColor,
                                                          ),
                                                          SizedBox(height: 16),
                                                          CustomText(
                                                            L10Helper.of(
                                                              context,
                                                            ).onceThisAddress,
                                                            fontSize: 14,

                                                            color: Color(
                                                              0xFF4B4747,
                                                            ),
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            maxLines: 3,
                                                          ),
                                                          SizedBox(height: 20),
                                                          Row(
                                                            children: [
                                                              Expanded(
                                                                child: CustomButton(
                                                                  color: AppColors
                                                                      .whiteColor,
                                                                  borderColor:
                                                                      AppColors
                                                                          .themeColor,
                                                                  textColor:
                                                                      AppColors
                                                                          .themeColor,
                                                                  isBorder:
                                                                      true,
                                                                  text:
                                                                      L10Helper.of(
                                                                        context,
                                                                      ).yes,
                                                                  onPressed: () {
                                                                    controller
                                                                        .address
                                                                        .removeAt(
                                                                          index,
                                                                        );
                                                                    Get.back();
                                                                    controller
                                                                        .update([
                                                                          'addressList',
                                                                        ]);
                                                                  },
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 10,
                                                              ),
                                                              Expanded(
                                                                child: CustomButton(
                                                                  text:
                                                                      L10Helper.of(
                                                                        context,
                                                                      ).no,
                                                                  onPressed: () {
                                                                    Get.back();
                                                                  },
                                                                ),
                                                              ),
                                                            ],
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
                                        child: Container(
                                          width: 85,
                                          height: 29,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: AppColors.blackColor,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              60,
                                            ),
                                          ),
                                          child: Center(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Image.asset(
                                                  AppAssets.delete,
                                                  width: 14,
                                                ),
                                                SizedBox(width: 8),
                                                CustomText(
                                                  L10Helper.of(context).delete,
                                                  color: AppColors.blackColor,
                                                  fontSize: 12,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
