import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/const/local_storage_constant.dart';
import 'package:map_club_new/main.dart';
import 'package:map_club_new/presentation/account/model/profile_model.dart';
import 'package:map_club_new/presentation/account/model/profile_request.dart';

class MyAccountController extends GetxController {
  bool isEdit = false;
  TextEditingController fName = TextEditingController();
  TextEditingController lName = TextEditingController();
  TextEditingController dob = TextEditingController();
  TextEditingController gender = TextEditingController();
  TextEditingController enrolmentLocation = TextEditingController();
  TextEditingController enrolmentDate = TextEditingController();
  TextEditingController referral = TextEditingController();
  TextEditingController city = TextEditingController();
  dynamic selectedGender;
  List<Map<String, dynamic>> genderList = [
    {'name': "Male", "id": 1},
    {'name': "Female", "id": 2},
  ];

  bool isLoading = true;

  Future<DateTime?> selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(DateTime.now().year - 18),
      firstDate: DateTime(1900),
      lastDate: DateTime(DateTime.now().year - 18),
    );
    if (picked != null) {
      print("Selected date: $picked");
    }
    return picked;
  }

  ProfileDataModel? dataModel;

  getProfileData(BuildContext context) async {
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.profile,
      context: context,
    );

    print('response...... $response');
    if (response != null) {
      dataModel = ProfileDataModel.fromJson(response);
      isLoading = false;
    }
    update(['profile']);
  }

  saveProfile(BuildContext context) async {
    var response  = await ApiCall.instance.postApiCall(
      endPoint: APIS.profileUpdate,
      context: context,
      body: ProfileRequest(
        firstName: fName.text,
        lastName: lName.text,
        birthDate: dob.text,
        city: city.text,
        gender: selectedGender['name'] ?? '',
        pin: '',
      ).toJson(),
    );

    print('response...... $response');

    update(['profile']);
    update(['edit']);
  }

  @override
  void onInit() {
    super.onInit();
    if (localStorage.read(LocalStorageConstant.isLogin) ?? false) {
      getProfileData(Get.context!);
    }
  }

  String formatEnrollmentDate(String rawDate) {
    try {
      final date = DateFormat("dd-MMM-yyyy HH:mm:ss").parseUtc(rawDate);
      final localDate = date.toLocal();
      return DateFormat("d MMMM yyyy, h:mm a").format(localDate);
    } catch (e) {
      return rawDate;
    }
  }
}
