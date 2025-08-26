import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../utiles/assets.dart';
import '../../plp/model/plp_data_model.dart';

class FilterMenuController extends GetxController {
  ChildElement? selectedCat;

  int minPrice = 0;
  int maxPrice = 30000;
  SfRangeValues priceValue = SfRangeValues(0, 30000);
  List selectedSubCat = [];
  List<FilterDatum> selectedBrand = [];
  List<FilterDatum> selectedSize = [];
  List<FilterDatum> selectedColor = [];
  List selectedDiscount = [];
  List sizeMenuTab = ['Normal', 'Asian', 'EU', 'UK'];
  String selectedTab = "Normal";
  String selectedSorting = "";
  List subCategory = ['Shop Shoes', 'Formal Shoes', "Heels", "Flats"];
  List<ChildElement> categoryList = [];
  List<FilterDatum> discount = [];
  List<FilterDatum> allDiscount = [];
  List<FilterDatum> allBrands = [];
  List<FilterDatum> brands = [];
  List<FilterDatum> allColor = [];
  List<FilterDatum> color = [];
  List<FilterDatum> allSize = [];
  List<FilterDatum> size = [];
  TextEditingController searchBrandController = TextEditingController();
  TextEditingController searchColourController = TextEditingController();
  TextEditingController searchSizeController = TextEditingController();
  TextEditingController searchDiscountController = TextEditingController();
  TextEditingController searchPriceController = TextEditingController();

  String formatCurrency(double value) {
    final formatter = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp. ',
      decimalDigits: 0,
    );
    return formatter.format(value);
  }
}
