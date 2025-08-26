import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/presentation/home/model/category_model.dart';
import 'package:map_club_new/presentation/home/model/home_content_model.dart';
import 'package:map_club_new/utiles/colors.dart';

import '../../../utiles/assets.dart';

class HomeController extends GetxController {
  int currentSliderIndex = 0;
  int currentFeaturedIndex = 0;
  int currentDealsIndex = 0;
  int discountedIndex = 0;
  bool isLoading = true;
  List mapClubPrivileges = [
    {
      "img": AppAssets.mapClubPoints,
      "title": "2,300",
      "subTitle": "MAPCLUB Points",
      "isActive": true,
    },
    {
      "img": AppAssets.enthusiastHome,
      "title": "Enthusiast",
      "subTitle": "Club Level",
    },
    {
      "img": AppAssets.couponsHome,
      "title": "3 Available",
      "subTitle": "Coupons",
      "isActive": true,
    },
    {
      "img": AppAssets.giftVoucher,
      "title": "4 Available",
      "subTitle": "E- Gift Voucher",
      "isActive": true,
    },
    {"img": AppAssets.mission, "title": "4 Available", "subTitle": "Missions"},
    {"img": AppAssets.wallet, "title": "260.0", "subTitle": "MAPCLUB Cash"},
  ];
  List featuresList = [
    {'name': "MAPCLUB Points", "img": AppAssets},
  ];
  bool left = true;

  Map? selectedSortOptionShoping;
  Map? selectedSortOptionTodayDeal;
  Map selectedBrandNam = {};
  Map selectedDealOption = {};
  String selectedEveryDealOption = "";
  String selectedDeals = "";
  List colors = [Color(0xFFFFF19B), AppColors.blueColor];
  List brandName = [
    {"name": "Nike", "image": "assets/static/img_nike.png"},
    {"name": "Puma", "image": "assets/static/img_puma.png"},
    {"name": "Lacoste", "image": "assets/static/img_lacoste.png"},
  ];
  List dealOption = [
    {"name": "Sports", "image": "assets/static/img_nike.png"},
    {"name": "Beauty", "image": "assets/static/img_puma.png"},
    {"name": "Footwear", "image": "assets/static/img_lacoste.png"},
  ];
  List dealSubCatOption = [
    {"name": "Accesories", "image": "assets/static/img_nike.png"},
    {"name": "Bags", "image": "assets/static/img_puma.png"},
    {"name": "Clothing", "image": "assets/static/img_lacoste.png"},
  ];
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

  List dealsFilterList = ["All", "Online", "Banks/Partners", "In Store"];
  HomeContentModel? data;

  getHomeData(BuildContext context) async {
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.homeContent,
      context: context,
    );

    print('response.......... $response');
    if (response != null) {
      data = HomeContentModel.fromJson(response);
    }
  }

  List<CategoryData> categoryData = [];

  bool isDataLoad = true;

  getCategories(BuildContext context) async {
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.contentsNavigation,
      context: context,
    );

    print('response.............. $response');
    ProductCategoryModel model = ProductCategoryModel.fromJson(response);
    categoryData = model.data;
    print('category .. ${categoryData.first.image}');
    print('category.. ${categoryData.first.url}');
    isDataLoad = false;
    update(['isLoading']);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getHomeData(Get.context!);
    getCategories(Get.context!);
  }
}
