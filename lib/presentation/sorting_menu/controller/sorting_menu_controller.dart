import 'package:get/get.dart';

import '../../../utiles/assets.dart';

class SortingMenuController extends GetxController{

  Map? selectedSorting;
  List sortingMenu = [
    {"name": "Most Popular", "img": AppAssets.popular,"code":""},
    {"name": "Newest", "img": AppAssets.newest,"code":"listtime_desc"},
    {"name": "Price: Low to High", "img": AppAssets.trendingUp,"code":"salesprice_asc"},
    {"name": "Price: High to Low", "img": AppAssets.trendingDown,"code":"salesprice_desc"},
    {"name": "Discounts", "img": AppAssets.discount,"code":""},
    {"name": "Customer Rating ", "img": AppAssets.rating,"code":""},
  ];

}