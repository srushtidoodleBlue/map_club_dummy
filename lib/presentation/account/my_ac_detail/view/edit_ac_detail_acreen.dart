import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/account/model/profile_model.dart';
import 'package:map_club_new/presentation/account/my_ac_detail/controller/my_ac_controller.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';
import 'package:sizer/sizer.dart';

import '../../../../utiles/assets.dart';
import '../../../../utiles/colors.dart';
import '../../../../utiles/validator.dart';
import '../../../../widgets/common_drop_down.dart';
import '../../../../widgets/custom_text_widget.dart';

class EditAcDetailScreen extends StatefulWidget {
  const EditAcDetailScreen({super.key, required this.profileData});

  final Datum profileData;

  @override
  State<EditAcDetailScreen> createState() => _EditAcDetailScreenState();
}

class _EditAcDetailScreenState extends State<EditAcDetailScreen> {
  MyAccountController controller = Get.put(MyAccountController());
  GlobalKey<FormState> formKey = GlobalKey();

  initialization() {
    controller.fName.text = widget.profileData.firstName ?? '';
    controller.lName.text = widget.profileData.lastName ?? '';
    controller.dob.text = widget.profileData.birthDate ?? '';
    controller.enrolmentLocation.text =
        widget.profileData.enrollmentLocation ?? '';
    controller.enrolmentDate.text = widget.profileData.enrollmentDate ?? '';
    controller.referral.text = widget.profileData.referrerName ?? '';
    controller.selectedGender = controller.genderList.firstWhere(
      (g) => g['name'] == widget.profileData.gender,
      orElse: () => controller.genderList.first,
    );
  }

  @override
  void initState() {
    initialization();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 32, horizontal: 3.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.whiteColor,
      ),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  L10Helper.of(context).personalInfo,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3D3D3D),
                  fontSize: 20,
                ),
                GestureDetector(
                  onTap: () {
                    controller.isEdit = false;
                    controller.update(['edit']);
                  },
                  child: Image.asset(AppAssets.closeIcon, height: 12),
                ),
              ],
            ),
            SizedBox(height: 16),
            CustomTextField(
              controller.fName,
              labelText: L10Helper.of(context).firstName.toUpperCase(),
              isLabel: true,
              hintText: L10Helper.of(context).firstName,
              autoValidateMode: AutovalidateMode.onUserInteraction,
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller.lName,
              validator: (val) =>
                  AppValidators.validateName(controller.lName.text,L10Helper.of(context).lastNameISRequired),
              labelText: L10Helper.of(context).lastName.toUpperCase(),
              isLabel: true,
              hintText: L10Helper.of(context).lastName,
              autoValidateMode: AutovalidateMode.onUserInteraction,
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller.dob,
              hintText: '00/00/0000',

              // validator: (val) =>
              //     AppValidators.ageValidator(controller.dob.text),
              isLabel: true,
              labelText: L10Helper.of(context).dob.toUpperCase(),
              keyName: "txt_dob",
              readOnly: true,
              autoValidateMode: AutovalidateMode.onUserInteraction,
              suffixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Image.asset(AppAssets.calender, height: 24),
              ),
              onTap: () async {
                DateTime? date = await controller.selectDate(context);
                DateFormat dateFormat = DateFormat('dd/MM/yyyy');
                if (date != null) {
                  print('date formate...... ${dateFormat.format(date)}');
                  controller.dob.text = dateFormat.format(date);
                }
              },
            ),
            SizedBox(height: 12),
            GetBuilder<MyAccountController>(
              id: 'gender',

              builder: (controller) {
                // // Normalize gender list to have "value" key for display
                // final formattedGenderList = controller.genderList
                //     .map(
                //       (e) => {
                //         ...e,
                //         "value": e["name"] ?? e["label"] ?? e["value"],
                //       },
                //     )
                //     .toList();
                //
                // // Find the selected value from formatted list by ID match
                // final selected = formattedGenderList.firstWhere(
                //   (item) =>
                //       item["id"] == controller.selectedGender?["id"],
                //   orElse: () => {},
                // );
                return CustomDropdown(
                  value: controller.selectedGender,
                  hint: L10Helper.of(context).gender,
                  items: controller.genderList,
                  isLabel: true,
                  validator: (val) {
                    if (val == null) {
                      return L10Helper.of(context).genderRequired;
                    }
                    return null;
                  },

                  labelText: L10Helper.of(context).gender.toUpperCase(),

                  onChanged: (val) {
                    controller.selectedGender = val;
                    print('val........$val');
                    //  controller.update(['gender']);
                  },
                );
              },
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller.enrolmentLocation,
              validator: (val) => AppValidators.emptyValidation(
                controller.enrolmentLocation.text,
                L10Helper.of(context).enrolmentLocation,
              ),
              labelText: L10Helper.of(context).enrolmentLocation1,
              isLabel: true,
              readOnly: true,
              hintText: L10Helper.of(context).enrolmentLocation1,
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller.enrolmentDate,
              hintText: '00/00/0000',
              validator: (val) =>
                  AppValidators.ageValidator(controller.enrolmentDate.text),

              isLabel: true,
              labelText: L10Helper.of(context).enrolDate.toUpperCase(),
              keyName: "txt_dob",
              suffixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Image.asset(AppAssets.calender, height: 24),
              ),
              onTap: () async {
                DateTime? date = await controller.selectDate(context);
                DateFormat dateFormat = DateFormat('dd/MM/yyyy');
                if (date != null) {
                  print('date formate...... ${dateFormat.format(date)}');
                  controller.enrolmentDate.text = dateFormat.format(date);
                }
              },
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller.referral,
              validator: (val) => AppValidators.emptyValidation(
                controller.referral.text,
                L10Helper.of(context).referral,
              ),
              labelText: L10Helper.of(context).referral.toUpperCase(),
              isLabel: true,
              hintText: L10Helper.of(context).referral,
              autoValidateMode: AutovalidateMode.onUserInteraction,
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller.city,
              validator: (val) => AppValidators.emptyValidation(
                controller.city.text,
                L10Helper.of(context).domicCity,
              ),
              labelText: L10Helper.of(context).domicCity.toUpperCase(),
              isLabel: true,
              hintText: L10Helper.of(context).domicCity,
              autoValidateMode: AutovalidateMode.onUserInteraction,
            ),
            SizedBox(height: 25),
            CustomButton(
              text: L10Helper.of(context).saveChanges,
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  controller.saveProfile(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
