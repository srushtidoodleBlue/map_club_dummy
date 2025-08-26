import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../common_controller/country_model.dart';

class TransferPointsController extends GetxController {
  String selectedLabel = "";
  CountryData? selectedCountry;
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNoController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController personalMessage = TextEditingController();
}
