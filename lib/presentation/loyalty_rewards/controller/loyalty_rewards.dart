import 'package:get/get.dart';

class LoyaltyRewardsController extends GetxController{
  String ?selectedCategory;
  bool isFilterMenuOpened=false;
  List categories =[
    'All',
    'Fashion Universe',
    'Style Universe',
  ];
  Map ?sortingLoyalty;
}