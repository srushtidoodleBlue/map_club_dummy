import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/const/local_storage_constant.dart';
import 'package:map_club_new/main.dart';
import 'package:map_club_new/presentation/account/model/profile_model.dart';

class AccountController extends GetxController {
  ProfileDataModel? dataModel;
  bool isPushNotification = true;

  getProfileData(BuildContext context) async {
    if (localStorage.read(LocalStorageConstant.isLogin)) {
      var response = await ApiCall.instance.getApiCall(
        endPoint: APIS.profile,
        context: context,
      );
      log('response profile data ...... ${response}');
      if (response != null) {
        dataModel = ProfileDataModel.fromJson(response);
      }
    }

    update(['profile']);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    if (localStorage.read(LocalStorageConstant.isLogin) ?? false) {
      getProfileData(Get.context!);
    }
  }
}
