import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/address_book/controller/address_book_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';

import '../../../common_controller/select_country_controller.dart';
import '../../../utiles/validator.dart';
import '../../../widgets/common_cached_network.dart';
import '../../../widgets/common_drop_down.dart';
import '../../../widgets/custom_function.dart';
import '../../../widgets/custom_text_widget.dart';

class AddEditAddressScreen extends StatefulWidget {
  final bool? isEdit;

  AddEditAddressScreen({super.key, this.isEdit});

  @override
  State<AddEditAddressScreen> createState() => _AddEditAddressScreenState();
}

class _AddEditAddressScreenState extends State<AddEditAddressScreen> {
  AddressBookController controller = Get.put(AddressBookController());
  SelectCountryController selectController = Get.put(SelectCountryController());
  GlobalKey<FormState> formKey =GlobalKey();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((_) {
      print(
        'data..........${selectController.allCountryData.first.countryPrefix}',
      );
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
      backgroundColor: AppColors.whiteColor,
      appBar: BackArrowAppBar(title: (widget.isEdit??false)?L10Helper.of(context).editAddress:L10Helper.of(context).addNewAddress),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  CustomTextField(
                    controller.name,
                    labelColor: Color(0xFF333333),
                    validator: (val) =>
                        AppValidators.validateName(controller.name.text,L10Helper.of(context).nameISRequired),
                    isLabel: true,
                    labelText: L10Helper.of(context).fullNameFirstLast,
                    hintText: L10Helper.of(context).eneterName,
                  ),
                  SizedBox(height: 13),
                  CustomTextField(
                    controller.mobileNo,
                    isRequired: true,
                    keyName: 'txt_field_log_mobile',
                    isLabel: true,
                    // topPadding: 13,
                    keyboardType: TextInputType.phone,
                    validator: (val) => AppValidators.validateMobile(
                      value: controller.mobileNo.text ?? '',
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
                        child: GetBuilder<AddressBookController>(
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
                                        controller.selectedCountry?.countryFlag ??
                                            '',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  CustomText(
                                    "+${controller.selectedCountry?.countryPrefix ?? ''}",
                                    color:
                                        context.theme.textTheme.titleLarge!.color,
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
                    labelText: L10Helper.of(context).mobileNo,
                    hintText: L10Helper.of(context).enterYourMobile,
                  ),
                  SizedBox(height: 13),
                  Row(
                    children: [
                      Expanded(
                        child: CustomDropdownDynamic(
                          isRequired: true,
                          value: controller.selectedCountryName == null
                              ? null
                              : controller.selectedCountryName,
                          hint: L10Helper.of(context).select,
                          items: [
                            for (
                              int i = 0;
                              i < selectController.allCountryData.length;
                              i++
                            ) ...[
                              DropdownMenuItem(
                                value: selectController.allCountryData[i],
                                child: CustomText(
                                  selectController.allCountryData[i].countryName,
                                ),
                              ),
                            ],
                          ],
                          isLabel: true,
                          validator: (val) {
                            if (val == null) {
                              return L10Helper.of(context).countryRequired;
                            }
                            return null;
                          },

                          labelText: L10Helper.of(context).country,
                          onChanged: (val) {
                            controller.selectedCountryName = val;
                            print('val........$val');
                            //  controller.update(['gender']);
                          },
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: CustomDropdownDynamic(
                          isRequired: true,
                          value: controller.selectedCityName == null
                              ? null
                              : controller.selectedCityName,
                          hint: L10Helper.of(context).select,
                          items: [
                            for (
                              int i = 0;
                              i < selectController.allCountryData.length;
                              i++
                            ) ...[
                              DropdownMenuItem(
                                value: selectController.allCountryData[i],
                                child: CustomText(
                                  selectController.allCountryData[i].countryName,
                                ),
                              ),
                            ],
                          ],
                          isLabel: true,
                          validator: (val) {
                            if (val == null) {
                              return L10Helper.of(context).cityRequired;
                            }
                            return null;
                          },

                          labelText: L10Helper.of(context).city,
                          onChanged: (val) {
                            controller.selectedCityName = val;
                            print('val........$val');
                            //  controller.update(['gender']);
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 13),
                  CustomTextField(
                    controller.addressLine1,
                    isRequired: true,
                    labelColor: Color(0xFF333333),
                    validator: (val) => AppValidators.emptyValidation(
                      controller.addressLine1.text,
                      L10Helper.of(context).addLine1,
                    ),
                    isLabel: true,
                    labelText: L10Helper.of(context).addLine1,
                    hintText: L10Helper.of(context).enterAddLine1,
                  ),
                  SizedBox(height: 13),
                  CustomTextField(
                    controller.addressLine2,
                    isRequired: true,
                    labelColor: Color(0xFF333333),
                    isLabel: true,
                    labelText: L10Helper.of(context).addLine2,
                    hintText: L10Helper.of(context).enterAddLine2,
                  ),
                  SizedBox(height: 13),
                  CustomDropdownDynamic(
                    value: controller.selectedProvience == null
                        ? null
                        : controller.selectedProvience,
                    hint: L10Helper.of(context).province,
                    items: [
                      for (
                        int i = 0;
                        i < selectController.allCountryData.length;
                        i++
                      ) ...[
                        DropdownMenuItem(
                          value: selectController.allCountryData[i],
                          child: CustomText(
                            selectController.allCountryData[i].countryName,
                          ),
                        ),
                      ],
                    ],
                    isLabel: true,
                    validator: (val) {
                      if (val == null) {
                        return L10Helper.of(context).requiresProvince;
                      }
                      return null;
                    },

                    labelText: L10Helper.of(context).province,
                    onChanged: (val) {
                      controller.selectedProvience = val;
                      print('val........$val');
                      //  controller.update(['gender']);
                    },
                  ),
                  SizedBox(height: 13),
                  CustomTextField(
                    controller.postalCode,
                    labelColor: Color(0xFF333333),
                    isLabel: true,
                    validator: (val)=>AppValidators.emptyValidation(controller.postalCode.text, L10Helper.of(context).postalCode),

                    labelText: L10Helper.of(context).postalCode,
                    hintText: L10Helper.of(context).postalCode,
                  ),
                  SizedBox(height: 26),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      addressTypeBox(
                        L10Helper.of(context).home,
                        AppAssets.homeAdd,
                      ),
                      addressTypeBox(
                        L10Helper.of(context).office,
                        AppAssets.officeAdd,
                      ),
                      addressTypeBox(
                        L10Helper.of(context).others,
                        AppAssets.otherAdd,
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  InkWell(
                    hoverColor: AppColors.transparentColor,
                    focusColor: AppColors.transparentColor,
                    splashColor: AppColors.transparentColor,
                    highlightColor: AppColors.transparentColor,
                    onTap: (){
                      controller.isDefaultAdd=!controller.isDefaultAdd;
                      controller.update(['isDefault']);
                    },
                    child: GetBuilder<AddressBookController>(
                      id: 'isDefault',
                      builder: (controller) {
                        return Row(
                          children: [
                            Image.asset((controller.isDefaultAdd)?AppAssets.checkBox:AppAssets.unCheckBox, height: 18, width: 18),
                            SizedBox(width: 16),
                            CustomText(
                              L10Helper.of(context).makeThisMyDefaultAdd,
                              color: AppColors.textColor,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        );
                      }
                    ),
                  ),
                  SizedBox(height: 22,),
                  CustomButton(text: (widget.isEdit??false)?L10Helper.of(context).editAddress:L10Helper.of(context).addAddress, onPressed: (){

                    if(formKey.currentState!.validate()){

                    }
                  },width: Get.width*0.9,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget addressTypeBox(String name, String img) {
    return InkWell(
      onTap: () {
        controller.selctedType = name;
        controller.update(['type']);
      },
      highlightColor: AppColors.transparentColor,
      splashColor: AppColors.transparentColor,
      focusColor: AppColors.transparentColor,
      hoverColor: AppColors.transparentColor,
      child: GetBuilder<AddressBookController>(
        id: "type",
        builder: (controller) {
          return Container(
            width: 105,
            height: 42,
            decoration: BoxDecoration(
              color: controller.selctedType == name
                  ? AppColors.themeColor
                  : AppColors.whiteColor,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: AppColors.themeColor),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  img,
                  height: 21,
                  width: 21,
                  color: controller.selctedType != name
                      ? AppColors.themeColor
                      : AppColors.whiteColor,
                ),
                SizedBox(width: 10),
                CustomText(
                  name,
                  fontSize: 14,
                  fontWeight: controller.selctedType == name
                      ? FontWeight.w700
                      : FontWeight.w400,
                  color: controller.selctedType == name
                      ? AppColors.whiteColor
                      : AppColors.themeColor,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
