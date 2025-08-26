import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/common_controller/country_model.dart';
import 'package:map_club_new/widgets/common_cached_network.dart';

import '../utiles/assets.dart';
import '../utiles/colors.dart';
import '../widgets/custom_text_widget.dart';
import 'localization_helper.dart';

class SelectCountryController extends GetxController {
  TextEditingController searchCountry = TextEditingController();
  CountryData? selectedCountryData;
  List<CountryData> allCountryData = [];
  List<CountryData> countryData = [];
  List<CountryData> searchData = [];
  List<CountryData> countryPop = [];
  List countryCodes = ['62', '91', '63', '64'];
  bool isLoading = true;

  selectCountryDialog({
    required Function(CountryData selectedCountry) onSelectCountry,
    CountryData? selectedCountry,
  }) {
    // countryData=List.from(allCountryData);
    // countryData=List.from(allCountryData);
    // countryPop = countryData
    //     .where((data) => countryCodes.contains(data.countryPrefix))
    //     .toList();
    // countryData.removeWhere(
    //       (data) => countryCodes.contains(data.countryPrefix),
    // );
    Get.dialog(
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 25),
        child: Container(
          height: 610,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 30),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      print('tapp..');
                      Get.back();
                    },
                    child: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 5),
                  CustomText(
                    L10Helper.of(Get.context!).selectCountry,
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                    textAlign: TextAlign.center,
                    color: Get.context!.theme.textTheme.labelLarge!.color,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(left: 28),
                child: CustomText(
                  L10Helper.of(Get.context!).helpUsFindYou,
                  color: Get.context!.theme.textTheme.bodySmall!.color,
                  fontSize: 10,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ),
              const SizedBox(height: 25),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadowColor,
                      offset: Offset(0, 2),
                      spreadRadius: 2,
                      blurRadius: 2,
                    ),
                  ],
                  border: Border.all(color: const Color(0xFFE6E6E6)),
                ),
                child: TextField(
                  controller: searchCountry,
                  style: TextStyle(fontSize: 12),
                  onChanged: (val) {
                    print('val...... $val');
                    log('all country length... ${allCountryData.length}');
                    // final matches = allCountryData.where((ele)=>ele.countryName=="India");
                    List<CountryData> matches = List.from(
                      allCountryData
                          .where(
                            (ele) =>
                                ele.countryName != null &&
                                ele.countryName!.toLowerCase().contains(
                                  val.toLowerCase(),
                                ),
                          )
                          .toList(),
                    );

                    print('pep data... ${matches.length}');
                    countryData = List.from(matches);
                    countryPop = List.from(
                      countryData
                          .where(
                            (data) => countryCodes.contains(data.countryPrefix),
                          )
                          .toList(),
                    );
                    countryData.removeWhere(
                      (data) => countryCodes.contains(data.countryPrefix),
                    );
                    update(['countryData']);
                  },
                  decoration: InputDecoration(
                    filled: false,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Image.asset(AppAssets.search, height: 20),
                    ),
                    hintText: L10Helper.of(Get.context!).searchCountryOrCode,
                    contentPadding: const EdgeInsets.only(bottom: 0, top: 4),
                    hintStyle: const TextStyle(
                      color: AppColors.hintColor,
                      fontSize: 10,
                    ),

                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Expanded(
                child: SingleChildScrollView(
                  child: GetBuilder<SelectCountryController>(
                    id: 'countryData',
                    builder: (controller) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Visibility(
                            visible: countryData.isEmpty && countryPop.isEmpty,
                            child: CustomText(
                              L10Helper.of(Get.context!).countryNotFound,
                              color: AppColors.hintColor,
                              fontSize: 13,
                            ),
                          ),
                          Visibility(
                            visible: controller.countryPop.isNotEmpty,
                            child: CustomText(
                              L10Helper.of(Get.context!).popularCountry,
                            ),
                          ),
                          Visibility(
                            visible: controller.countryPop.isNotEmpty,

                            child: SizedBox(height: 4),
                          ),
                          Visibility(
                            visible: controller.countryPop.isNotEmpty,

                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: countryPop.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    selectedCountryData = countryPop[index];
                                    onSelectCountry(
                                      selectedCountryData!,
                                    ); // Pass selected value
                                    update(['country']);
                                    Get.back();
                                  },
                                  child: GetBuilder<SelectCountryController>(
                                    id: "country",
                                    builder: (controller) {
                                      return GestureDetector(
                                        onTap: () {
                                          selectedCountryData =
                                              countryPop[index];
                                          onSelectCountry(
                                            selectedCountryData!,
                                          ); // Pass selected value
                                          update(['country']);
                                          Get.back();
                                        },
                                        child: countryTile(countryPop[index]),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                          Visibility(
                            visible: allCountryData.isNotEmpty,
                            child: SizedBox(height: 20),
                          ),
                          Visibility(
                            visible: countryData.isNotEmpty,

                            child: CustomText(
                              L10Helper.of(Get.context!).allCountries,
                            ),
                          ),
                          Visibility(
                            visible: countryData.isNotEmpty,

                            child: const SizedBox(height: 4),
                          ),
                          Visibility(
                            visible: countryData.isNotEmpty,

                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: countryData.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    selectedCountryData = countryData[index];
                                    onSelectCountry(
                                      selectedCountryData!,
                                    ); // Pass selected value
                                    update(['country']);
                                    Get.back();
                                  },
                                  child: countryTile(countryData[index]),
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }


  getCountryList(BuildContext context) async {
    var response = await ApiCall.instance.getApiCall(endPoint: APIS.prefixList,context: context);

    print('var response...... $response');
    CountryDataModel data = CountryDataModel.fromJson(response);
    allCountryData = List.from(data.data!);
    print(
      'length.... ${allCountryData.where((ele) => ele.countryName == "India")}',
    );
    countryData = data.data!;
    countryPop = List.from(
      countryData
          .where((data) => countryCodes.contains(data.countryPrefix))
          .toList(),
    );
    countryData.removeWhere(
      (data) => countryCodes.contains(data.countryPrefix),
    );
    searchData = List.from(countryData);
    print('length......... ${countryPop.length}');
    isLoading = false;
    update(['isLoading']);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    print('on init,,,,,,,,,,,');
  }

  Widget countryTile(CountryData countryData) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: GetBuilder<SelectCountryController>(
        id: "country",
        builder: (controller) {
          return Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        selectedCountryData == countryData
                            ? Image.asset(
                                AppAssets.radioSelect,
                                color: Get.context!.theme.primaryColor,
                                height: 18,
                              )
                            : Image.asset(AppAssets.radioUnSelect, height: 18),
                        const SizedBox(width: 15),
                        Container(
                          height: 18,
                          child: CustomCachedNetwork(
                            imageUrl: countryData.countryFlag,
                            key: ValueKey(countryData.countryFlag),
                          ),
                        ),

                        const SizedBox(width: 10),
                        Expanded(
                          child: CustomText(
                            countryData.countryName,
                            color: Color(0xFF231F20),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  CustomText(
                    "+${countryData.countryPrefix}",
                    color: Color(0xFF231F20),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
