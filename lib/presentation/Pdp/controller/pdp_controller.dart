import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:map_club_new/api/api_call.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/presentation/Pdp/model/rating_model.dart';
import 'package:map_club_new/presentation/Pdp/model/reviews_data_model.dart';
import 'package:map_club_new/presentation/dashboard/controller/dashboard_controller.dart';
import 'package:map_club_new/presentation/plp/model/recommended_product_model.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_function.dart';

import '../../clothing_size_guide/view/clothing_size_screen.dart';
import '../model/product_detail_model.dart';

class PDPController extends GetxController {
  DashboardController dashboardController =Get.put(DashboardController());
  addToCart({
    required BuildContext context,
    String? productCode,
    int? qty,
    String? skuCode,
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

        hideLoader();
        dashboardController.getCartCount(context);
      }
    }
  }
}
