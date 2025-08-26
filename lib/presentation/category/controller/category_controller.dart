import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../api/api_call.dart';
import '../../../api/apis.dart';
import '../../home/model/category_model.dart';

class CategoryController extends GetxController {
  CategoryData? selectedCat;
  CategoryData? selectedSubCat;
  CategoryData? selectedSubCat1;
  CategoryData? selectedSubCat2;
  List<CategoryData> categoryData = [];
  bool isDataLoad = true;
  int? expandedIndex;

  getCategories(BuildContext context) async {
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.contentsNavigation,
      context: context,
    );

    print('response.............. $response');
    ProductCategoryModel model = ProductCategoryModel.fromJson(response);
    categoryData = model.data
        .where((element) => element.children.isNotEmpty)
        .toList();
    print('category .. ${categoryData.first.image}');
    print('category.. ${categoryData.first.url}');
    isDataLoad = false;
    update(['isLoading']);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getCategories(Get.context!);
  }
}
