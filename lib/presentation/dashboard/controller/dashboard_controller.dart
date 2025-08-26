import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';

class DashboardController extends GetxController{
  int selectedIndex=0;
  int cartCount=0;
  getCartCount(BuildContext context) async {
    var response =await ApiCall.instance.getApiCall(endPoint: APIS.cartCount, context: context);
    if(response!=null){
      if(response['success']){
        cartCount=response['data'].first;
        update(['cartCount']);
      }
    }
  }
}
