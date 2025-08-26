import 'package:get/get.dart';

import '../../../utiles/colors.dart';

class EarnPointsController extends GetxController{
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
  bool isFilterMenuOpened=false;
  Map ?selectedSortion;

  List colors=[AppColors.blackColor,AppColors.lightGrey];
}