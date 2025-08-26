import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/change_mobile/controller/chnage_mobile_controller.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../common_controller/select_country_controller.dart';
import '../../../utiles/colors.dart';
import '../../../utiles/validator.dart';
import '../../../widgets/common_cached_network.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_function.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/custom_text_widget.dart';

class ChangeMobileScreen extends StatefulWidget {
  const ChangeMobileScreen({super.key});

  @override
  State<ChangeMobileScreen> createState() => _ChangeMobileScreenState();
}

class _ChangeMobileScreenState extends State<ChangeMobileScreen> {
  ChangeMobileController controller =Get.put(ChangeMobileController());
  SelectCountryController selectController = Get.put(SelectCountryController());
  GlobalKey<FormState> formKey =GlobalKey();
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((_){
      controller.selectedCountry=selectController.allCountryData.where((ele)=>ele.countryPrefix=="91").first;
      selectController.selectedCountryData=controller.selectedCountry;
      controller.update(['changeCountry']);

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).changeEmailAddress),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                CustomTextField(
                  controller.phoneController,
                  keyName: 'txt_field_log_mobile',
                  isLabel: true,
                  // topPadding: 13,
                  keyboardType: TextInputType.phone,
                  validator: (val) => AppValidators.validateMobile(
                    value: controller.phoneController.text ?? '',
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
                      child: GetBuilder<ChangeMobileController>(
                        id: 'changeCountry',
                        builder: (controller) {
                          print(
                            'cont... ${controller.selectedCountry?.countryCode}',
                          );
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
                                    imageUrl: controller
                                        .selectedCountry?.countryFlag??'',
                                    key: ValueKey(
                                      controller
                                          .selectedCountry!
                                          .countryFlag!,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                CustomText(
                                  "+${controller.selectedCountry?.countryPrefix??''}",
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
                  labelText: L10Helper.of(context).enterYourNewMobile,
                  hintText: L10Helper.of(context).mobileNumber,
                ),
                SizedBox(height: 24),
                CustomButton(
                  text: L10Helper.of(context).saveChanges,
                  onPressed: () {
                    if(formKey.currentState!.validate()){
                    }
                  },
                  width: 290,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
