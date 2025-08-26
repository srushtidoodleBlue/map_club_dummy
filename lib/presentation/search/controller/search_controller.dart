import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utiles/colors.dart';

class SearchPageController extends GetxController {
  TextEditingController search = Get.put(TextEditingController());
  List recentSearch = [
    "Adidas Sport Shoes",
    "Nike Shoes Mens",
    "Skechers Shoes",
    "Adidas Sport Shoes",
    "Nike Shoes Mens",
  ];
  List recentSearchCopy = [
    "Adidas Sport Shoes",
    "Nike Shoes Mens",
    "Skechers Shoes",
    "Adidas Sport Shoes",
    "Nike Shoes Mens",
  ];
  List youAlsoNeed=[
    {
      "name":"Running Shoes",
      "img":"assets/static/img_shoes.png"
    },
    {
      "name":"Gym Wear",
      "img":"assets/static/img_gym_wear.png"
    },
    {
      "name":"Sport Watches",
      "img":"assets/static/img_sport_watch.png"
    },
    {
      "name":"Accessories",
      "img":"assets/static/img_assecories.png"
    },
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
  List colors = [Color(0xFFFFF19B), AppColors.blueColor];

}
