import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/const/local_storage_constant.dart';
import 'package:map_club_new/main.dart';
import 'package:map_club_new/presentation/dashboard/controller/dashboard_controller.dart';
import 'package:map_club_new/presentation/login/view/login_screen.dart';
import 'package:map_club_new/widgets/custom_function.dart';

import '../model/wish_list_model.dart';


class WishListController extends GetxController {
  DashboardController dashboardController=Get.put(DashboardController());
  int page = 1;
  bool isLoading = true;
  bool isMore = true;
  int totalCount=0;

  List<Product> productList = [];

  getWishList(BuildContext context, {bool isInit = false}) async {
    if (isInit) {
      productList.clear();
      page = 1;
      isLoading = true;
      isMore=true;
      update(['isLoading']);
    }
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.wishList,
      context: context,
      queryParams: {"pageSize": 15, "page": page},
    );
    if (response != null) {
      if (response['success']) {
        totalCount=0;
        WishListDataModel dataModel = WishListDataModel.fromJson(response);
        totalCount=dataModel.pagedata!.totalCount!.toInt()??0;
        productList.addAll(dataModel.data.first.products);

        if(dataModel.data.first.products.isEmpty){
          isMore=false;
        }
        isLoading = false;
        update(['isLoading']);
      }
    }
  }

  addToWishlist({
    BuildContext? context,
    String? productId,
    Function? function,
  }) async {
    if (localStorage.read(LocalStorageConstant.isLogin)) {
      showLoader();
      var response = await ApiCall.instance.postApiCall(
        endPoint: "${APIS.wishList}/$productId",
        context: context!,
        isLoader: true,
      );
      print('response...');
      if (response != null) {
        if (response['success']) {
          if (function != null) {
            function!();
          }
        }
      }
    } else {
      Get.to(() => LoginScreen());
    }
  }

  removeFromWishList({
    BuildContext? context,
    String? productId,
    Function? function,
  }) async
  {
    showLoader();
    var response = await ApiCall.instance.deleteApiCall(
      endPoint: "${APIS.wishList}/$productId",
      context: context!,
      isLoader: true,
    );
    print('response...');
    if (response != null) {
      if (response['success']) {
        if (function != null) {
          function!();
          update(['isLoading']);
        }
      }
    }
  }

  addToCart({
    required BuildContext context,
    String? productCode,
    int? qty,
    String? skuCode,
    int ?index
  }) async
  {
    showLoader();
    var response = await ApiCall.instance.postApiCall(
      endPoint: APIS.cart,
      isLoader: true,
      context: context,

      body: {"productCode": productCode, "quantity": qty, "skuCode": skuCode},
    );
    if (response != null) {
      if (response['success']) {
        productList.removeAt(index!);
        update(['updateWishList']);
        hideLoader();
        dashboardController.getCartCount(context);
      }
    }
  }
}
