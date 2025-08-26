import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../utiles/colors.dart';

class BrandDetailController extends GetxController {
  int currentSliderIndex =0;
  List colors = [Color(0xFFFFF19B), AppColors.blueColor];

  List categoryList =[
    {
      "name":"Running",
      "img":"assets/static/img_running.png"
    },
    {
      "name":"Sneakers",
      "img":"assets/static/img_sneakers.png"
    },
    {
      "name":"Golf",
      "img":"assets/static/img_golf.png"
    },
    {
      "name":"Fitness",
      "img":"assets/static/img_fitness.png"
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
      'labelText': 'Buy 2 or more get 20% off'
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
      'labelText': 'Buy 2 or more get 20% off'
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
      'labelText': 'Buy 2 or more get 20% off'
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
      'labelText': 'Buy 2 or more get 20% off'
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
      'labelText': 'Buy 2 or more get 20% off'
    },
  ];
  Map selectedBrandNam = {};


  Map? selectedSortOption;
  List brandName = [
    {"name": "Nike", "image": "assets/static/img_nike.png"},
    {"name": "Puma", "image": "assets/static/img_puma.png"},
    {"name": "Lacoste", "image": "assets/static/img_lacoste.png"}
  ];
}
