import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/assets.dart';

import '../../../common_controller/country_model.dart';

class AddressBookController extends GetxController {
  TextEditingController name=TextEditingController();
  TextEditingController mobileNo=TextEditingController();
  TextEditingController country=TextEditingController();
  TextEditingController city=TextEditingController();
  TextEditingController addressLine1=TextEditingController();
  TextEditingController addressLine2=TextEditingController();
  TextEditingController province=TextEditingController();
  TextEditingController postalCode=TextEditingController();
  CountryData? selectedCountry;
  CountryData? selectedCountryName;
  CountryData? selectedCityName;
  CountryData? selectedProvience;
  String selctedType ="Home";
  bool isDefaultAdd=false;

  List address = [
    {'type': "Home", "isDefault": true},
    {'type': "Office", "isDefault": false},
    {'type': "Home", "isDefault": false},
    {'type': "Office", "isDefault": false},
    {'type': "Home", "isDefault": false},
    {'type': "Home", "isDefault": false},
  ];
}
