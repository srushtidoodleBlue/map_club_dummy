import 'dart:developer';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/presentation/home/model/category_model.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../category/model/content_page_model.dart';
import '../../filter_menu/controller/filter_menu_controller.dart';
import '../model/plp_data_model.dart';
import '../model/product_code_model.dart';

class PLPController extends GetxController {
  FilterMenuController filterMenuController = Get.put(FilterMenuController());
  bool isLoading = true;
  bool isPageLoading = false;
  int page = 1;
  bool isFilterMenuOpened = false;
  CategoryData? selectedSubCat;
  List<CategoryData> subCategory = [];
  CategoryData? selectedCat;
  Map? selectedSortion;
  List<Product> plpDataList = [];
  PlpDataModel? plpDataModel;
  List colors = [AppColors.textColor, AppColors.lightBgColor];
  List productList = [
    {
      'image': 'assets/static/img_book.png',
      'title': 'Nike',
      'subTitle': 'Elegant Full-Length Strapless Jumpsuit',
      'sold': 5,
      'rating': 3.0,
      'price': '90.000',
      'ogPrice': '120.00',
      'discount': '40',
      'labelText': 'Buy 2 or more get 20% off',
    },
    {
      'image': 'assets/static/img_watch.png',
      'title': 'Nike',
      'subTitle': 'Elegant Full-Length Strapless Jumpsuit',
      'sold': 5,
      'rating': 3.0,
      'price': '90.000',
      'ogPrice': '120.00',
      'discount': '40',
      'labelText': 'Buy 2 or more get 20% off',
    },
    {
      'image': 'assets/static/img_purse.png',
      'title': 'Nike',
      'subTitle': 'Elegant Full-Length Strapless Jumpsuit',
      'sold': 5,
      'rating': 3.0,
      'price': '90.000',
      'ogPrice': '120.00',
      'discount': '40',
      'labelText': 'Buy 2 or more get 20% off',
    },
    {
      'image': 'assets/static/img_purse.png',
      'title': 'Nike',
      'subTitle': 'Elegant Full-Length Strapless Jumpsuit',
      'sold': 5,
      'rating': 3.0,
      'price': '90.000',
      'ogPrice': '120.00',
      'discount': '40',
      'labelText': 'Buy 2 or more get 20% off',
    },
    {
      'image': 'assets/static/img_purse.png',
      'title': 'Nike',
      'subTitle': 'Elegant Full-Length Strapless Jumpsuit',
      'sold': 5,
      'rating': 3.0,
      'price': '90.000',
      'ogPrice': '120.00',
      'discount': '40',
      'labelText': 'Buy 2 or more get 20% off',
    },
  ];
  List<Filter> filterData = [];
  String searchCode = "";
  String brand = '';
  String color = '';
  String size = '';
  String discount = '';
  String category = '';

  getPLPData(
    String url,
    BuildContext context, {
    bool? isInit,
    bool isFilter = false,
  }) async
  {
    print('url........${url}');
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.contents,
      context: context,
      queryParams: {"url": url},
    );
    if (response != null) {
      log("response plp  ... ${response}");
      if (response['success']) {
        ProducCodeModel dataModel = ProducCodeModel.fromJson(response);
        String code =
            dataModel
                .data
                .first
                .contents[1]
                .columns
                .first
                .content!
                .searchUrlParam ??
            '';
        searchCode = code;
        pdpSearch(context, isInit: isInit??false, isFilter: isFilter);
      }
      else{
        isLoading = false;
        isPageLoading = false;
        update(['isLoading']);
        update(['isPageLoading']);
      }
    }
  }

  pdpSearch(
    BuildContext context, {
    bool isPagination = false,
    bool? isInit,
    bool isFilter = false,
  }) async {
    isPageLoading = isPagination;
    update(['isPageLoading']);
    brand = filterMenuController.selectedBrand
        .where((data) => data.name!.toUpperCase() != "ALL")
        .map((e) => e.code)
        .join(",");
    color = filterMenuController.selectedColor
        .where((data) => data.name!.toUpperCase() != "ALL")
        .map((e) => e.code)
        .join(",");
    size = filterMenuController.selectedSize
        .where((data) => data.name!.toUpperCase() != "ALL")
        .map((e) => e.code)
        .join(",");
    discount = filterMenuController.selectedDiscount
        .where((data) => data.name.toString().toUpperCase() != "ALL")
        .map((e) => e.code)
        .join(",");
    category = filterMenuController.selectedCat?.categoryCode ?? '';
    print('color....... ${color}');
    if (isFilter) {
      plpDataList.clear();
      isLoading=true;
      update(['isLoading']);
    }
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.pdpDataSearch,
      context: context,
      queryParams: {
        "sc": searchCode.replaceAll("sc=", "").replaceAll("sc=", ""),
        "page": page,
        if (brand.isNotEmpty) ...{
          "${plpDataModel!.data.first.filters.where((data) => data.title == "BRAND").first.type}":
              brand,
        },
        if (color.isNotEmpty) ...{
          "${plpDataModel!.data.first.filters.where((data) => data.title == "COLOR").first.type}":
              color,
        },
        if (size.isNotEmpty) ...{
          "${plpDataModel!.data.first.filters.where((data) => data.title == "SIZE").first.type}":
              size,
        },

        if (discount.isNotEmpty) ...{
          "${plpDataModel!.data.first.filters.where((data) => data.title == "DISCOUNT").first.type}":
              discount,
        },
        if (!isInit!) ...{
          "fprcmin": filterMenuController.priceValue.start,
          "fprcmax": filterMenuController.priceValue.end,
        },
        if(selectedSortion!=null)...{
          "sortCode":selectedSortion!['code']
        }
      },
    );
    if (response != null) {
      if (response['success']) {
        plpDataModel = PlpDataModel.fromJson(response);
        plpDataList.addAll(plpDataModel!.data.first.products);
        filterData = plpDataModel!.data.first.filters;
        if (isInit!) {
          filterMenuController.categoryList =
              plpDataModel!.data.first.categories;
          filterMenuController.brands = plpDataModel!.data.first.filters
              .where(
                (data) => (data.title == "BRAND") && (data.visible ?? false),
              )
              .first
              .data;
          filterMenuController.brands.insert(
            0,
            FilterDatum(
              name: "All",
              code: "",
              colorHex: '',
              colorImage: '',
              price: 0,
            ),
          );
          filterMenuController.allBrands = List.from(
            filterMenuController.brands,
          );
          filterMenuController.color = plpDataModel!.data.first.filters
              .where(
                (data) => (data.title == "COLOR") && (data.visible ?? false),
              )
              .first
              .data;
          filterMenuController.color.insert(
            0,
            FilterDatum(
              code: '',
              colorHex: '',
              colorImage: '',
              name: "All",
              price: 0,
            ),
          );
          filterMenuController.allColor = List.from(filterMenuController.color);

          filterMenuController.discount = plpDataModel!.data.first.filters
              .where(
                (data) => (data.title == "DISCOUNT") && (data.visible ?? false),
              )
              .first
              .data;
          filterMenuController.discount.insert(
            0,
            FilterDatum(
              code: '',
              colorHex: '',
              colorImage: '',
              name: "All",
              price: 0,
            ),
          );
          filterMenuController.allDiscount = List.from(
            filterMenuController.discount,
          );

          filterMenuController.size = plpDataModel!.data.first.filters
              .where(
                (data) => (data.title == "SIZE") && (data.visible ?? false),
              )
              .first
              .data;
          filterMenuController.allSize = List.from(filterMenuController.size);

          filterMenuController.minPrice =
              ((plpDataModel!.data.first.filters
                          .where((data) => data.title == "PRICE")
                          .first
                          .data
                          .where((ele) => ele.code == "fprcmin")
                          .first
                          .price) ??
                      0)
                  .toInt();
          filterMenuController.maxPrice =
              ((plpDataModel!.data.first.filters
                          .where((data) => data.title == "PRICE")
                          .first
                          .data
                          .where((ele) => ele.code == "fprcmax")
                          .first
                          .price) ??
                      0)
                  .toInt();
          filterMenuController.priceValue = SfRangeValues(
            filterMenuController.minPrice,
            filterMenuController.maxPrice,
          );
        }
        isLoading = false;
        isPageLoading = false;
        update(['isLoading']);
        update(['isPageLoading']);
      }
      else{
        isLoading = false;
        isPageLoading = false;
        update(['isLoading']);
        update(['isPageLoading']);
      }
    }
    else{
      isLoading = false;
      isPageLoading = false;
      update(['isLoading']);
      update(['isPageLoading']);
    }
    log("plp data... ${response}");
  }
}
