import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:map_club_new/presentation/Pdp/model/reviews_data_model.dart';
import 'package:map_club_new/presentation/dashboard/controller/dashboard_controller.dart';
import 'package:map_club_new/presentation/dashboard/view/dash_board_screen.dart';
import 'package:map_club_new/presentation/wishlist/controller/wishlist_controller.dart';
import 'package:map_club_new/widgets/exclusive_price_widget.dart';
import 'package:map_club_new/widgets/show_toast.dart';

import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:sizer/sizer.dart';

import '../../../api/api_call.dart';
import '../../../api/apis.dart';
import '../../../common_controller/localization_helper.dart';
import '../../../const/app_constant.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/common_cached_network.dart';
import '../../../widgets/common_shimmer_widget.dart';
import '../../../widgets/common_widget.dart';
import '../../../widgets/common_widgets.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_function.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../clothing_size_guide/view/clothing_size_screen.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../../plp/model/recommended_product_model.dart';
import '../controller/pdp_controller.dart';
import '../model/product_detail_model.dart';
import '../model/rating_model.dart';
import '../product_review/view/product_review_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  String? productCode;
  String? categoryId;

  ProductDetailScreen({super.key, this.productCode, this.categoryId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with TickerProviderStateMixin {
  WishListController wishListController = Get.put(WishListController());
  PDPController controller = Get.put(PDPController());
  DashboardController dashboardController = Get.put(DashboardController());
  late AutoScrollController sizeController;
  PageController pageController = PageController();
  late TabController _tabController;
  late PageController _pageController;
  int selectedIndex = 0;
  bool isDataLoading = true;
  int page = 1;
  int quantity = 1;
  ProductDetailModel? productData;
  String? selectedColor;
  Skus? selectedSku;
  RatingDataModel? ratingDataModel;
  ReviewsDataModel? reviewDataModel;
  List<ReviewsData> reviewDataList = [];
  List<RecommedndedData> recommendedProductList = [];

  String timeAgoFromString(String dateString) {
    DateFormat format = DateFormat("MMM dd, yyyy"); // Matches "Jun 04, 2025"
    DateTime date = format.parse(dateString);

    final Duration diff = DateTime.now().difference(date);

    if (diff.inMinutes < 1) return "just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
    if (diff.inHours < 24) return "${diff.inHours} h ago";
    if (diff.inDays < 7)
      return "${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago";

    // If older than 7 days, show the original formatted date
    return format.format(date);
  }

  Future<void> getPDPData(
    BuildContext context, {
    String? productId,
    String? catId,
  }) async {
    sizeController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 100, MediaQuery.of(context).padding.bottom),
      axis: Axis.horizontal,
      suggestedRowHeight: 40,
    );

    var response = await ApiCall.instance.getApiCall(
      endPoint: "${APIS.pdpData}${productId ?? "SP200909024114"}",
      context: context,
      //  queryParams: {"sc": catId ?? "b315175b-7505-3383-b032-96b2eea80ce1"},
    );
    int scrollIndex = 0;
    if (response != null && response['success']) {
      productData = ProductDetailModel.fromJson(response);

      if (productData!.data.first.skus
          .where((data) => (data.inventory ?? 0) > 0)
          .isNotEmpty) {
        selectedSku = productData!.data.first.skus
            .where((data) => (data.inventory ?? 0) > 0)
            .first;

        print(
          'Selected SKU size: ${selectedSku!.attributes.where((atr1) => atr1.code == "s_size").first.value}',
        );

        // Find index of size attribute
        int? indexOfAttribute;
        for (int i = 0; i < productData!.data.first.attributes2.length; i++) {
          if (productData!.data.first.attributes2[i].code == "s_size") {
            indexOfAttribute = i;
            break;
          }
        }

        // Find index for scroll

        for (
          int j = 0;
          j <
              productData!
                  .data
                  .first
                  .attributes2[indexOfAttribute!]
                  .values
                  .length;
          j++
        ) {
          if (selectedSku!.attributes
                  .where((atr1) => atr1.code == "s_size")
                  .first
                  .value ==
              productData!.data.first.attributes2[indexOfAttribute].values[j]) {
            scrollIndex = j;
            break;
          }
        }

        print('Scroll index: $scrollIndex');
      } else {
        selectedSku = productData!.data.first.skus.first;
      }

      selectedColor = productData!.data.first.skus.first.attributes
          .where((data) => data.code == "s_color")
          .first
          .value;

      await getReviews(context, productCode: "SP200919002822");
      await getRatings(context, productCode: "SP200919002822");
      await getRecommendedProduct(context: context, productCode: productId);
      isDataLoading = false;
      controller.update(['isLoading']);

      // Scroll AFTER widget rebuild
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 100), () {
          sizeController.scrollToIndex(
            scrollIndex,
            preferPosition: AutoScrollPosition.middle,
          );
        });
      });
      print('Selected color: $selectedColor');
    } else {
      isDataLoading = false;
      controller.update(['isLoading']);
    }
  }

  getRatings(BuildContext context, {String? productCode}) async {
    var response = await ApiCall.instance.getApiCall(
      endPoint: "${APIS.pdpData}/$productCode/reviews/summary",
      context: context,
    );
    print('response....... $response');
    if (response != null) {
      ratingDataModel = RatingDataModel.fromJson(response);
    }
  }

  getReviews(BuildContext context, {String? productCode}) async {
    var response = await ApiCall.instance.getApiCall(
      endPoint: "${APIS.pdpData}/$productCode/reviews",
      context: context,
      queryParams: {"pageSize": 20, "page": page},
    );
    print('response....... $response');
    if (response != null) {
      reviewDataModel = ReviewsDataModel.fromJson(response);
      reviewDataList.addAll(reviewDataModel!.data);
    }
  }

  getSizeGuidance(String code, BuildContext context) async {
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.sizeChart + code,
      context: context,
    );
    print('response...... $response');
    if (response != null) {
      if (response['success']) {
        Get.to(() => Get.to(() => ClothingSizeScreen(code: "SP200828002348")));
      }
    }
  }

  getRecommendedProduct({
    @required String? productCode,
    @required BuildContext? context,
  }) async {
    var response = await ApiCall.instance.getApiCall(
      endPoint: APIS.pdpData + "${productCode}/recommendations",
      context: context!,
    );

    if (response != null) {
      if (response['success']) {
        RecommendedProductModel data = RecommendedProductModel.fromJson(
          response,
        );
        recommendedProductList = data.data;
      }
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    print('id.... ${widget.categoryId}');
    print('id.... ${widget.productCode}');
    getPDPData(
      context,
      catId: widget.categoryId,
      productId: widget.productCode,
    );
    _pageController = PageController();

    _tabController = TabController(length: 4, vsync: this)
      ..addListener(() {
        if (_tabController.indexIsChanging) {
          controller.update(['tabChange']);

          print('dgshgsh');
        }
      });

    _pageController.addListener(() {
      controller.update(['tabChange']);
    }); // you control the tabs manually
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _tabController.dispose(); // clean up
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: "", isLike: true, isCart: true),
      body: Container(
        child: GetBuilder<PDPController>(
          id: 'isLoading',
          builder: (controller) {
            return SingleChildScrollView(
              child: (isDataLoading)
                  ? shimmerWidget()
                  : GetBuilder<PDPController>(
                      id: "varient",
                      builder: (controller) {
                        return (productData == null)
                            ? productNotFound()
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GetBuilder<PDPController>(
                                    id: 'imgChange',
                                    builder: (controller) {
                                      return SizedBox(
                                        height: 410,
                                        child: Stack(
                                          children: [
                                            PageView.builder(
                                              controller: pageController,
                                              scrollDirection: Axis.horizontal,
                                              itemCount: selectedSku!
                                                  .mobileImages
                                                  .length,
                                              onPageChanged: (val) {
                                                selectedIndex = val;
                                              },
                                              itemBuilder: (context, index) {
                                                return SizedBox(
                                                  height: 300,
                                                  width: Get.width,
                                                  child: CustomCachedNetwork(
                                                    key: ValueKey(
                                                      selectedSku!
                                                          .mobileImages[index],
                                                    ),
                                                    imageUrl: selectedSku!
                                                        .mobileImages[index],
                                                    boxFit: BoxFit.cover,
                                                  ),
                                                );
                                              },
                                            ),
                                            Align(
                                              alignment: Alignment.bottomRight,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  right: 15,
                                                  bottom: 15,
                                                ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        log('tapped...');
                                                        if (productData!
                                                                .data
                                                                .first
                                                                .favorite ??
                                                            false) {
                                                          wishListController
                                                              .removeFromWishList(
                                                                context:
                                                                    context,
                                                                productId:
                                                                    productData!
                                                                        .data
                                                                        .first
                                                                        .id,
                                                                function: () {
                                                                  productData!
                                                                          .data
                                                                          .first
                                                                          .favorite =
                                                                      false;
                                                                  controller
                                                                      .update([
                                                                        'wishlist',
                                                                      ]);
                                                                },
                                                              );
                                                        } else {
                                                          wishListController
                                                              .addToWishlist(
                                                                productId:
                                                                    productData!
                                                                        .data
                                                                        .first
                                                                        .id,
                                                                context:
                                                                    context,
                                                                function: () {
                                                                  productData!
                                                                          .data
                                                                          .first
                                                                          .favorite =
                                                                      true;
                                                                  controller
                                                                      .update([
                                                                        'wishlist',
                                                                      ]);
                                                                },
                                                              );
                                                        }
                                                      },
                                                      child: GetBuilder<PDPController>(
                                                        id: 'wishlist',
                                                        builder: (controller) {
                                                          return Container(
                                                            height: 32,
                                                            width: 32,
                                                            decoration: BoxDecoration(
                                                              color: AppColors
                                                                  .whiteColor,
                                                              shape: BoxShape
                                                                  .circle,
                                                              boxShadow: [
                                                                BoxShadow(
                                                                  color: AppColors
                                                                      .textColor
                                                                      .withAlpha(
                                                                        50,
                                                                      ),
                                                                  offset:
                                                                      const Offset(
                                                                        0,
                                                                        3,
                                                                      ),
                                                                  spreadRadius:
                                                                      1,
                                                                  blurRadius: 3,
                                                                ),
                                                              ],
                                                            ),
                                                            child: Center(
                                                              child:
                                                                  (productData!
                                                                          .data
                                                                          .first
                                                                          .favorite ??
                                                                      false)
                                                                  ? Image.asset(
                                                                      AppAssets
                                                                          .likeFill,

                                                                      height:
                                                                          20,
                                                                    )
                                                                  : Image.asset(
                                                                      AppAssets
                                                                          .like,
                                                                      color: AppColors
                                                                          .textColor,
                                                                      height:
                                                                          16,
                                                                    ),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                    const SizedBox(height: 15),
                                                    Container(
                                                      height: 32,
                                                      width: 32,
                                                      decoration: BoxDecoration(
                                                        color: AppColors
                                                            .whiteColor,
                                                        shape: BoxShape.circle,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: AppColors
                                                                .textColor
                                                                .withAlpha(50),
                                                            offset:
                                                                const Offset(
                                                                  0,
                                                                  3,
                                                                ),
                                                            spreadRadius: 1,
                                                            blurRadius: 3,
                                                          ),
                                                        ],
                                                      ),
                                                      child: Center(
                                                        child: Image.asset(
                                                          AppAssets.share,
                                                          color: AppColors
                                                              .textColor,
                                                          height: 16,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    height: 78,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount:
                                          selectedSku!.mobileImages.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 3,
                                            horizontal: 4,
                                          ),
                                          child: GestureDetector(
                                            onTap: () {
                                              pageController.animateToPage(
                                                index,
                                                duration: const Duration(
                                                  milliseconds: 100,
                                                ),
                                                curve: Curves.decelerate,
                                              );
                                              selectedIndex = index;
                                              // controller.update(['imgChange']);
                                            },
                                            child: SizedBox(
                                              width: 78,
                                              child: CustomCachedNetwork(
                                                imageUrl: selectedSku!
                                                    .mobileImages[index],
                                                key: ValueKey(
                                                  selectedSku!
                                                      .mobileImages[index],
                                                ),
                                                boxFit: BoxFit.cover,
                                                borderRadius: 6,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 15,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          productData!.data.first.brandName ??
                                              "-",
                                          fontSize: (16).sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        const SizedBox(height: 8),
                                        CustomText(
                                          productData!.data.first.name ?? "-",
                                          fontSize: (14.5).sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        const SizedBox(height: 8),
                                        CustomText(
                                          "${L10Helper.of(context).productCode} ${productData!.data.first.codeLabel}",
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFF636363),
                                        ),
                                        // const SizedBox(height: 16),
                                        // Row(
                                        //   children: [
                                        //     Image.asset(
                                        //       AppAssets.rate,
                                        //       height: 11,
                                        //     ),
                                        //     SizedBox(width: 4),
                                        //     CustomText(
                                        //       "4.0 |",
                                        //       fontSize: 12,
                                        //       fontWeight: FontWeight.w500,
                                        //       color: AppColors.blackColor,
                                        //     ),
                                        //     CustomText(
                                        //       " 5 items sold",
                                        //       fontWeight: FontWeight.w400,
                                        //       fontSize: 12,
                                        //       color: AppColors.blueColor,
                                        //     ),
                                        //     // SizedBox(
                                        //     //   width: 90,
                                        //     //   // color: Colors.yellow,
                                        //     //   child: RatingBarIndicator(
                                        //     //     rating: 3,
                                        //     //     itemBuilder: (context, index) =>
                                        //     //         Padding(
                                        //     //           padding:
                                        //     //           const EdgeInsets.symmetric(horizontal: 2),
                                        //     //           child: Image.asset(
                                        //     //             AppAssets.rate,
                                        //     //             height: 16,
                                        //     //           ),
                                        //     //         ),
                                        //     //     itemCount: 5,
                                        //     //     itemSize: 16,
                                        //     //     direction: Axis.horizontal,
                                        //     //   ),
                                        //     // ),
                                        //     // const SizedBox(
                                        //     //   width: 5,
                                        //     // ),
                                        //     // CustomText(
                                        //     //   "4.0 |  150 Reviews",
                                        //     //   fontSize: 10.sp,
                                        //     //   fontWeight: FontWeight.w500,
                                        //     // ),
                                        //   ],
                                        // ),
                                        const SizedBox(height: 16),
                                        exclusivePrice(),
                                        SizedBox(height: 8),
                                        Row(
                                          children: [
                                            CustomText(
                                              "${selectedSku!.salePriceLabel}",
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.blackColor,
                                              fontSize: 16,
                                            ),
                                            const SizedBox(width: 8),
                                            Container(
                                              height: 22,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: AppColors.themeColor,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Center(
                                                child: CustomText(
                                                  "${selectedSku!.attributes.where((atr) => atr.code == "s_disc").first.value}% + 50%",
                                                  fontSize: 13,
                                                  color: AppColors.whiteColor,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        CustomText(
                                          "${selectedSku!.priceLabel}",
                                          fontWeight: FontWeight.w400,
                                          fontSize: 15,
                                          textDecoration:
                                              TextDecoration.lineThrough,
                                          color: const Color(0xFF8B8989),
                                        ),
                                        const SizedBox(height: 10),
                                        Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.lightRedColor,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),

                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          child: CustomText(
                                            "Buy 2 or more get 20% off",
                                            color: AppColors.themeColor,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 9.3,
                                          ),
                                        ),

                                        const SizedBox(height: 20),
                                        CustomText(
                                          L10Helper.of(context).chooseSize,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFF555454),
                                        ),
                                        const SizedBox(height: 8),
                                        SizedBox(
                                          height: 32,
                                          child: Center(
                                            child: Row(
                                              children: [
                                                Container(
                                                  constraints:
                                                      const BoxConstraints(
                                                        maxWidth: 240,
                                                      ),
                                                  child: GetBuilder<PDPController>(
                                                    id: 'isLoading',
                                                    builder: (controller) {
                                                      if (isDataLoading ||
                                                          productData == null) {
                                                        return const Center(
                                                          child:
                                                              CircularProgressIndicator(),
                                                        );
                                                      }

                                                      var sizeValues =
                                                          productData!
                                                              .data
                                                              .first
                                                              .attributes2
                                                              .where(
                                                                (attri) =>
                                                                    attri
                                                                        .code ==
                                                                    "s_size",
                                                              )
                                                              .first
                                                              .values;

                                                      return ListView.separated(
                                                        controller:
                                                            sizeController,
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        itemCount:
                                                            sizeValues.length,
                                                        itemBuilder: (context, index) {
                                                          var value =
                                                              sizeValues[index];
                                                          return AutoScrollTag(
                                                            key: ValueKey(
                                                              index,
                                                            ),
                                                            controller:
                                                                sizeController!,
                                                            index: index,
                                                            child: GestureDetector(
                                                              onTap: () {
                                                                sizeController!.scrollToIndex(
                                                                  index,
                                                                  preferPosition:
                                                                      AutoScrollPosition
                                                                          .middle,
                                                                );

                                                                Skus
                                                                sku = productData!.data.first.skus.firstWhere(
                                                                  (ele) =>
                                                                      ele.attributes
                                                                              .where(
                                                                                (
                                                                                  atr,
                                                                                ) =>
                                                                                    atr.code ==
                                                                                    "s_size",
                                                                              )
                                                                              .first
                                                                              .value ==
                                                                          value &&
                                                                      ele.attributes
                                                                              .where(
                                                                                (
                                                                                  atr,
                                                                                ) =>
                                                                                    atr.code ==
                                                                                    "s_color",
                                                                              )
                                                                              .first
                                                                              .value ==
                                                                          selectedColor,
                                                                );

                                                                if ((sku.inventory ??
                                                                        0) >
                                                                    1) {
                                                                  selectedSku =
                                                                      sku;
                                                                } else {
                                                                  showToast(
                                                                    1,
                                                                    msg: L10Helper.of(
                                                                      context,
                                                                    ).thisSizeISOutOfStock,
                                                                    context:
                                                                        context,
                                                                  );
                                                                }

                                                                controller
                                                                    .update([
                                                                      'varient',
                                                                    ]);
                                                              },
                                                              child: GetBuilder<PDPController>(
                                                                id: 'size',
                                                                builder: (controller) {
                                                                  bool
                                                                  isSelected =
                                                                      selectedSku!
                                                                          .attributes
                                                                          .where(
                                                                            (
                                                                              atr,
                                                                            ) =>
                                                                                atr.code ==
                                                                                "s_size",
                                                                          )
                                                                          .first
                                                                          .value ==
                                                                      value;

                                                                  return Container(
                                                                    height: 32,
                                                                    padding:
                                                                        const EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              8,
                                                                        ),
                                                                    constraints:
                                                                        const BoxConstraints(
                                                                          minWidth:
                                                                              32,
                                                                        ),
                                                                    decoration: BoxDecoration(
                                                                      color:
                                                                          isSelected
                                                                          ? AppColors.transparentColor
                                                                          : AppColors.whiteColor,
                                                                      border: Border.all(
                                                                        color:
                                                                            isSelected
                                                                            ? AppColors.themeColor
                                                                            : AppColors.lightBorderColorColor,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                    ),
                                                                    child: Center(
                                                                      child: CustomText(
                                                                        value,
                                                                        fontSize:
                                                                            14,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                        separatorBuilder:
                                                            (context, index) =>
                                                                const SizedBox(
                                                                  width: 13,
                                                                ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                GestureDetector(
                                                  onTap: () {
                                                    getSizeGuidance(
                                                      widget.productCode!,
                                                      context,
                                                    );
                                                  },
                                                  child: CustomText(
                                                    L10Helper.of(
                                                      context,
                                                    ).showChart,
                                                    fontSize: 10,
                                                    height: 2,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors.blackColor,
                                                    textDecoration:
                                                        TextDecoration
                                                            .underline,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),

                                        const SizedBox(height: 22),
                                        Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomText(
                                                  L10Helper.of(context).colour,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  color: const Color(
                                                    0xFF555454,
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                GetBuilder<PDPController>(
                                                  id: 'color',
                                                  builder: (controller) {
                                                    return Container(
                                                      height: 30,
                                                      constraints:
                                                          BoxConstraints(
                                                            minWidth: 158,
                                                            maxWidth: 167,
                                                          ),
                                                      child: ListView.separated(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        shrinkWrap: true,
                                                        itemCount: productData!
                                                            .data
                                                            .first
                                                            .attributes2
                                                            .where(
                                                              (attri) =>
                                                                  attri.code ==
                                                                  "s_color",
                                                            )
                                                            .first
                                                            .values
                                                            .length,
                                                        itemBuilder: (context, index) {
                                                          var value = productData!
                                                              .data
                                                              .first
                                                              .attributes2
                                                              .where(
                                                                (attri) =>
                                                                    attri
                                                                        .code ==
                                                                    "s_color",
                                                              )
                                                              .first
                                                              .values[index];
                                                          print(
                                                            'value......... color ${value}',
                                                          );
                                                          return GestureDetector(
                                                            onTap: () {
                                                              Skus
                                                              sku = productData!
                                                                  .data!
                                                                  .first
                                                                  .skus
                                                                  .where(
                                                                    (data) =>
                                                                        data.attributes
                                                                            .where(
                                                                              (
                                                                                atr,
                                                                              ) =>
                                                                                  atr.code ==
                                                                                  "s_color",
                                                                            )
                                                                            .first
                                                                            .value ==
                                                                        value['name'],
                                                                  )
                                                                  .first;
                                                              if ((sku.inventory ??
                                                                      0) >
                                                                  1) {
                                                                selectedSku =
                                                                    sku;
                                                                selectedColor =
                                                                    value['name'];
                                                              } else {
                                                                showToast(
                                                                  1,
                                                                  msg: L10Helper.of(
                                                                    context,
                                                                  ).thisColorISOutOfStock,
                                                                  context:
                                                                      context,
                                                                );
                                                              }

                                                              // print('data............. ${controller.selectedSku!.attributes.where((atr) => atr.code == "s_color_code").first.value}',);

                                                              controller.update(
                                                                ['varient'],
                                                              );
                                                            },
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                  color:
                                                                      (selectedSku!
                                                                              .attributes
                                                                              .where(
                                                                                (
                                                                                  atr,
                                                                                ) =>
                                                                                    atr.code ==
                                                                                    "s_color_code",
                                                                              )
                                                                              .first
                                                                              .value ==
                                                                          value['code'])
                                                                      ? AppColors
                                                                            .themeColor
                                                                      : AppColors
                                                                            .blackColor,
                                                                ),
                                                              ),
                                                              child: Padding(
                                                                padding:
                                                                    const EdgeInsets.all(
                                                                      1.5,
                                                                    ),
                                                                child: Container(
                                                                  height: 30,
                                                                  width: 30,
                                                                  padding:
                                                                      const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            8,
                                                                      ),
                                                                  decoration: BoxDecoration(
                                                                    color: hexToColor(
                                                                      value['hex'],
                                                                    ),
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                        separatorBuilder:
                                                            (
                                                              BuildContext
                                                              context,
                                                              int index,
                                                            ) {
                                                              return Container(
                                                                width: 8,
                                                              );
                                                            },
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                            const SizedBox(width: 10),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomText(
                                                  "${L10Helper.of(context).quantity}:",
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  color: const Color(
                                                    0xFF555454,
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                Stack(
                                                  children: [
                                                    Container(
                                                      height: 32,
                                                      width: 76,
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 10,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: AppColors
                                                            .whiteColor,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                        border: Border.all(
                                                          color: AppColors
                                                              .lightBorderColorColor,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () {
                                                              if (quantity >
                                                                  1) {
                                                                quantity--;
                                                              }
                                                              controller.update(
                                                                ['quantity'],
                                                              );
                                                            },
                                                            child: const Icon(
                                                              Icons.remove,
                                                              size: 16,
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            width: 5,
                                                          ),
                                                          CustomText(
                                                            quantity.toString(),
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          const SizedBox(
                                                            width: 5,
                                                          ),
                                                          InkWell(
                                                            onTap: () {
                                                              if (quantity +
                                                                      1 <=
                                                                  (productData!
                                                                          .data!
                                                                          .first
                                                                          .inventory ??
                                                                      0)) {
                                                                quantity++;
                                                              } else {
                                                                showToast(
                                                                  1,
                                                                  msg:
                                                                      "Only ${productData!.data.first.inventory.toString()} Item Left",
                                                                  context:
                                                                      context,
                                                                );
                                                              }
                                                              controller.update(
                                                                ['quantity'],
                                                              );
                                                            },
                                                            child: const Icon(
                                                              Icons.add,
                                                              size: 16,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Visibility(
                                                      visible:
                                                          (selectedSku!
                                                                  .inventory ??
                                                              0) <
                                                          0,
                                                      child: Container(
                                                        height: 32,
                                                        width: 76,
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              horizontal: 10,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color: AppColors
                                                              .whiteColor
                                                              .withAlpha(170),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 19),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: InkWell(
                                                onTap: () {
                                                  if ((selectedSku!.inventory ??
                                                          0) >
                                                      0) {
                                                    controller.addToCart(
                                                      context: context,
                                                      productCode: productData!
                                                          .data
                                                          .first
                                                          .code,
                                                      qty: quantity,
                                                      skuCode:
                                                          selectedSku!.code ??
                                                          '-',
                                                    );
                                                  }
                                                },

                                                focusColor:
                                                    AppColors.transparentColor,
                                                highlightColor:
                                                    AppColors.transparentColor,
                                                hoverColor:
                                                    AppColors.transparentColor,
                                                splashColor:
                                                    AppColors.transparentColor,
                                                child: Container(
                                                  height: 40,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.whiteColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          30,
                                                        ),
                                                    border: Border.all(
                                                      color: context
                                                          .theme
                                                          .primaryColor,
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Image.asset(
                                                          AppAssets.bag,
                                                          height: 20,
                                                          color: AppColors
                                                              .themeColor,
                                                        ),
                                                        SizedBox(width: 6),
                                                        CustomText(
                                                          L10Helper.of(
                                                            context,
                                                          ).addToCart,
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: AppColors
                                                              .themeColor,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 20),
                                            Expanded(
                                              child: CustomButton(
                                                text: L10Helper.of(
                                                  context,
                                                ).buyNow,
                                                onPressed: () {},
                                                keyName: 'btn_buy_now',
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 20),
                                        HtmlWidget(
                                          productData!.data.first.description ??
                                              '',
                                        ),
                                        // CustomText(
                                        //   "Make a bold statement in this red dress, featuring a clean neckline,"
                                        //   " flattering fitted bodice, and flowy silhouette that elongates "
                                        //   "your frame.",
                                        //   maxLines: 16,
                                        //   fontWeight: FontWeight.w300,
                                        //   color: AppColors.darkTextColor,
                                        //   //Color(0xFF9A9A9A),
                                        // ),
                                        const SizedBox(height: 16),
                                        TabBar(
                                          padding: EdgeInsets.zero,
                                          isScrollable: true,
                                          unselectedLabelColor:
                                              AppColors.hintColor,
                                          dividerColor: AppColors.dividerColor,
                                          indicatorAnimation:
                                              TabIndicatorAnimation.linear,
                                          tabAlignment: TabAlignment.start,
                                          unselectedLabelStyle: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: AppConstant.dmSans,
                                          ),
                                          labelPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 10,
                                              ),
                                          indicatorSize:
                                              TabBarIndicatorSize.tab,
                                          indicatorPadding: EdgeInsets.zero,
                                          labelStyle: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: AppConstant.dmSans,
                                          ),
                                          controller: _tabController,
                                          tabs: [
                                            tabs(
                                              name: L10Helper.of(
                                                context,
                                              ).aboutItem,
                                            ),
                                            tabs(
                                              name: L10Helper.of(
                                                context,
                                              ).shipping,
                                            ),
                                            tabs(
                                              name: L10Helper.of(
                                                context,
                                              ).returnPolicy,
                                            ),
                                            tabs(
                                              name: L10Helper.of(
                                                context,
                                              ).productRegistration,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        GetBuilder<PDPController>(
                                          id: 'tabChange',
                                          builder: (controller) {
                                            return SizedBox(
                                              width: Get.width,
                                              // height: _tabController.index == 0
                                              //     ? 370
                                              //     : (_tabController.index == 1)
                                              //     ? 400
                                              //     : (_tabController.index == 2)
                                              //     ? 175
                                              //     : 50,
                                              child: _tabController.index == 0
                                                  ? aboutItem()
                                                  : (_tabController.index == 1)
                                                  ? shipping()
                                                  : (_tabController.index == 2)
                                                  ? returnPolicy()
                                                  : Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                            top: 8.0,
                                                          ),
                                                      child: HtmlWidget(
                                                        productData!
                                                                .data
                                                                .first
                                                                .details
                                                                .where(
                                                                  (data) =>
                                                                      data.title ==
                                                                      "Product Registration",
                                                                )
                                                                .first
                                                                .description ??
                                                            '',
                                                      ),
                                                    ),
                                            );

                                            // Row(
                                            //   // controller: _pageController,
                                            //   // onPageChanged: (index) => _tabController.index = index,
                                            //   children: [
                                            //     aboutItem(),
                                            //     shipping(),
                                            //     returnPolicy(),
                                            //     Container(
                                            //       child: titleVal(
                                            //         title: L10Helper.of(context).number,
                                            //         val: "NA18251902405",
                                            //       ),
                                            //     ),
                                            //   ],
                                            // ),
                                          },
                                        ),
                                        const SizedBox(height: 14),
                                        CustomText(
                                          L10Helper.of(
                                            context,
                                          ).reviewsAndRating,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        const SizedBox(height: 16),
                                        (ratingDataModel!
                                                    .data
                                                    .first
                                                    .averageScore !=
                                                0)
                                            ? Row(
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .end,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          CustomText(
                                                            ratingDataModel!
                                                                .data
                                                                .first
                                                                .averageScore
                                                                .toString(),
                                                            fontSize: 35,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                  bottom: 10,
                                                                ),
                                                            child: CustomText(
                                                              " /${ratingDataModel!.data.first.maxScore}",
                                                              fontSize: 16,
                                                              color: AppColors
                                                                  .hintColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      child: Column(
                                                        children: [
                                                          for (var item
                                                              in ratingDataModel!
                                                                  .data
                                                                  .first
                                                                  .details
                                                                  .reversed) ...[
                                                            ratingRow(
                                                              rate: item.score,
                                                              value:
                                                                  (ratingDataModel!
                                                                              .data
                                                                              .first
                                                                              .totalReviews ??
                                                                          0) >
                                                                      0
                                                                  ? (item.count ??
                                                                            0) /
                                                                        (ratingDataModel!.data.first.totalReviews ??
                                                                            0)
                                                                  : 0.0,
                                                              votes: item.count
                                                                  .toString(),
                                                            ),
                                                            const SizedBox(
                                                              height: 5,
                                                            ),
                                                          ],
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 10),
                                                ],
                                              )
                                            : Center(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 20,
                                                        bottom: 10,
                                                      ),
                                                  child: CustomText(
                                                    L10Helper.of(
                                                      context,
                                                    ).reviewsAreComingSoon,
                                                    fontSize: 16,
                                                    color: AppColors.textColor,
                                                  ),
                                                ),
                                              ),
                                        const SizedBox(height: 20),
                                        CustomText(
                                          L10Helper.of(
                                            context,
                                          ).reviewsWithImages,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        // const SizedBox(height: 16),
                                        // GestureDetector(
                                        //   onTap: () {
                                        //     Get.to(
                                        //       () => const ProductReviewScreen(),
                                        //     );
                                        //   },
                                        //   child: Container(
                                        //     height: 36,
                                        //     padding: const EdgeInsets.symmetric(
                                        //       horizontal: 10,
                                        //     ),
                                        //     decoration: BoxDecoration(
                                        //       boxShadow: [
                                        //         BoxShadow(
                                        //           color: Color(0xFFF3F2EE),
                                        //           offset: Offset(0, 2),
                                        //           blurRadius: 2,
                                        //         ),
                                        //       ],
                                        //       color: AppColors.whiteColor,
                                        //       borderRadius:
                                        //           BorderRadius.circular(10),
                                        //     ),
                                        //     child: Row(
                                        //       mainAxisAlignment:
                                        //           MainAxisAlignment.center,
                                        //       children: [
                                        //         Image.asset(
                                        //           AppAssets.write,
                                        //           height: 20,
                                        //           width: 20,
                                        //         ),
                                        //         SizedBox(width: 4),
                                        //         CustomText(
                                        //           L10Helper.of(
                                        //             context,
                                        //           ).writeAReview,
                                        //           fontSize: 14,
                                        //           color: context
                                        //               .theme
                                        //               .primaryColor,
                                        //         ),
                                        //       ],
                                        //     ),
                                        //   ),
                                        // ),
                                        const SizedBox(height: 24),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              height: (Get.width - 50) / 3,
                                              width: (Get.width - 50) / 3,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: CustomCachedNetwork(
                                                imageUrl: selectedSku!
                                                    .mobileImages
                                                    .first,
                                                key: ValueKey(
                                                  selectedSku!
                                                      .mobileImages
                                                      .first,
                                                ),
                                                borderRadius: 12,
                                                boxFit: BoxFit.cover,
                                              ),
                                            ),
                                            Container(
                                              height: (Get.width - 50) / 3,
                                              width: (Get.width - 50) / 3,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: CustomCachedNetwork(
                                                imageUrl: selectedSku!
                                                    .mobileImages
                                                    .first,
                                                key: ValueKey(
                                                  selectedSku!
                                                      .mobileImages
                                                      .first,
                                                ),
                                                borderRadius: 12,
                                                boxFit: BoxFit.cover,
                                              ),
                                            ),
                                            Container(
                                              height: (Get.width - 50) / 3,
                                              width: (Get.width - 50) / 3,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Stack(
                                                children: [
                                                  Container(
                                                    height:
                                                        (Get.width - 50) / 3,
                                                    width: (Get.width - 50) / 3,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                    ),
                                                    child: CustomCachedNetwork(
                                                      imageUrl: selectedSku!
                                                          .mobileImages
                                                          .first,
                                                      key: ValueKey(
                                                        selectedSku!
                                                            .mobileImages
                                                            .first,
                                                      ),
                                                      borderRadius: 12,
                                                      boxFit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  Container(
                                                    height:
                                                        (Get.width - 50) / 3,
                                                    width: (Get.width - 50) / 3,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      color: AppColors
                                                          .blackColor
                                                          .withAlpha(50),
                                                    ),
                                                    child: Center(
                                                      child: CustomText(
                                                        "400+",
                                                        color: AppColors
                                                            .whiteColor,
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 20),
                                        (reviewDataList.isNotEmpty)
                                            ? ListView.builder(
                                                shrinkWrap: true,
                                                itemCount:
                                                    reviewDataList.length,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                itemBuilder: (context, index) {
                                                  ReviewsData reviewData =
                                                      reviewDataList[index];
                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 5,
                                                        ),
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                            10,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: AppColors
                                                            .whiteColor,
                                                        border: Border.all(
                                                          color: AppColors
                                                              .lightBorderColorColor,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              13,
                                                            ),
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              CircleAvatar(
                                                                radius: 20,
                                                                backgroundImage:
                                                                    NetworkImage(
                                                                      selectedSku!
                                                                          .mobileImages
                                                                          .first,
                                                                    ),
                                                              ),
                                                              const SizedBox(
                                                                width: 10,
                                                              ),
                                                              Expanded(
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    CustomText(
                                                                      reviewData
                                                                              .reviewer ??
                                                                          '-',
                                                                      fontSize:
                                                                          16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                    const SizedBox(
                                                                      height: 2,
                                                                    ),
                                                                    Row(
                                                                      children: [
                                                                        Container(
                                                                          width:
                                                                              95,

                                                                          // color: Colors.yellow,
                                                                          child: RatingBarIndicator(
                                                                            rating:
                                                                                (reviewData.score ??
                                                                                        0)
                                                                                    .toDouble() ??
                                                                                0,
                                                                            itemBuilder:
                                                                                (
                                                                                  context,
                                                                                  index,
                                                                                ) {
                                                                                  return Padding(
                                                                                    padding: const EdgeInsets.symmetric(
                                                                                      horizontal: 10,
                                                                                    ),
                                                                                    child: Image.asset(
                                                                                      AppAssets.reviewStar,
                                                                                    ),
                                                                                  );
                                                                                },
                                                                            itemCount:
                                                                                5,
                                                                            itemSize:
                                                                                18,
                                                                            direction:
                                                                                Axis.horizontal,
                                                                          ),
                                                                        ),
                                                                        CustomText(
                                                                          timeAgoFromString(
                                                                            reviewData.date!,
                                                                          ),
                                                                          fontSize:
                                                                              14,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          color:
                                                                              AppColors.darkTextColor,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              const Icon(
                                                                Icons
                                                                    .more_vert_rounded,
                                                                size: 20,
                                                              ),
                                                              const SizedBox(
                                                                width: 10,
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(height: 12),
                                                          CustomText(
                                                            reviewData.review ??
                                                                "-",
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            maxLines: 5,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              )
                                            : Center(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 20,
                                                        bottom: 10,
                                                      ),
                                                  child: CustomText(
                                                    L10Helper.of(
                                                      context,
                                                    ).reviewsAreComingSoon,
                                                    fontSize: 16,
                                                    color: AppColors.textColor,
                                                  ),
                                                ),
                                              ),
                                        Visibility(
                                          visible:
                                              (reviewDataModel!
                                                      .pagedata!
                                                      .totalCount ??
                                                  0) >
                                              reviewDataList.length,
                                          child: Column(
                                            children: [
                                              SizedBox(height: 12),
                                              Container(
                                                height: 33,
                                                decoration: BoxDecoration(
                                                  color: AppColors.whiteColor,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    CustomText(
                                                      L10Helper.of(
                                                        context,
                                                      ).seeMoreReviews,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 13,
                                                      color:
                                                          AppColors.themeColor,
                                                    ),
                                                    SizedBox(width: 16),
                                                    Icon(
                                                      Icons
                                                          .arrow_forward_ios_rounded,
                                                      size: 18,
                                                      color:
                                                          AppColors.themeColor,
                                                    ),
                                                    // Image.asset(AppAssets.arrowNext,color:AppColors.themeColor,height: 27,),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        const SizedBox(height: 20),
                                        titleAndViewAll(
                                          title: L10Helper.of(
                                            context,
                                          ).youMayAlsoLike,
                                          function: () {},
                                          isSubTitle: false,
                                        ),
                                        const SizedBox(height: 10),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    // constraints: BoxConstraints(maxHeight: 400, minHeight: 345),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          for (
                                            int index = 0;
                                            index <
                                                recommendedProductList.length;
                                            index++
                                          ) ...[
                                            productCard(
                                              index,
                                              recommendedProductList.length,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                    // ListView.separated(
                                    //   separatorBuilder: (context, index) {
                                    //     return SizedBox(width: 8);
                                    //   },
                                    //   shrinkWrap: true,
                                    //   itemCount: controller
                                    //       .recommendedProductList
                                    //       .length,
                                    //   scrollDirection: Axis.horizontal,
                                    //   itemBuilder: (context, index) {
                                    //     return
                                    //   },
                                    // ),
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              );
                      },
                    ),
            );
          },
        ),
      ),
    );
  }

  Widget productNotFound() {
    return Container(
      height: Get.height * 0.7,
      width: Get.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomText(
            L10Helper.of(context).whoopsWrong,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.darkTextColor,
          ),
          SizedBox(height: 18),
          CustomText(
            L10Helper.of(context).thePageYouRequested,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.darkTextColor,
          ),
          SizedBox(height: 2),
          CustomText(
            L10Helper.of(context).letUsDirectTo,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.darkTextColor,
          ),
          SizedBox(height: 18),
          CustomText(
            L10Helper.of(context).forFurtherInquiry,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.hintColor,
          ),
          SizedBox(height: 2),
          CustomText(
            "021-309 67 627",
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.hintColor,
          ),
          SizedBox(height: 18),
          CustomButton(
            radius: 12,

            text: L10Helper.of(context).backToHomePage,
            width: Get.width * 0.8,
            onPressed: () {
              dashboardController.selectedIndex = 0;
              Get.offAll(() => DashBoardScreen());
            },
          ),
        ],
      ),
    );
  }

  Widget shimmerWidget() {
    return Column(
      children: [
        CommonShimmerWidget(
          width: Get.width,

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 410,
                decoration: BoxDecoration(
                  // shape: BoxShape.circle,
                  color: AppColors.lightGrey,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 78,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 7,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 4,
                      ),
                      child: Container(width: 78, color: AppColors.lightGrey),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 140,
                      color: AppColors.lightGrey,
                      height: 25,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 190,
                      color: AppColors.lightGrey,
                      height: 25,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 270,
                      color: AppColors.lightGrey,
                      height: 25,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 30,
                      width: 260,
                      color: AppColors.lightGrey,
                    ),
                    const SizedBox(height: 16),
                    exclusivePrice(),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Container(height: 25, width: 130),
                        const SizedBox(width: 8),
                        Container(
                          height: 22,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: AppColors.themeColor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      height: 25,
                      width: 100,
                      color: const Color(0xFF8B8989),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.lightRedColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),

                    const SizedBox(height: 20),
                    CustomText(
                      L10Helper.of(context).chooseSize,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF555454),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 32,
                      color: AppColors.lightGrey,
                      width: Get.width,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget tabs({String? name}) {
    return Tab(text: name);
  }

  Widget titleVal({String? title, String? val}) {
    return Row(
      children: [
        CustomText(
          "${title!}:",
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.darkTextColor,
        ),
        const SizedBox(width: 7),
        CustomText(
          val,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.blackColor,
        ),
      ],
    );
  }

  Widget ratingRow({num? rate, num? value, String? votes}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          // Star Icon
          Image.asset(AppAssets.reviewStar, height: 13, fit: BoxFit.contain),

          // Rating number (5, 4, 3 etc.)
          SizedBox(
            width: 15,
            child: Align(
              alignment: Alignment.centerRight,
              child: CustomText(
                rate.toString(),
                color: const Color(0xFF706C6C),
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(width: 10),

          // Progress Bar
          Expanded(
            child: LinearPercentIndicator(
              lineHeight: 8,
              padding: EdgeInsets.zero,
              percent: value!.toDouble() ?? 0.0,
              barRadius: const Radius.circular(12),
              backgroundColor: const Color(0xFFCECECE),
              progressColor: const Color(
                0xFF006D60,
              ), // replace with `context.theme.primaryColor`
            ),
          ),

          const SizedBox(width: 10),

          // Vote count
          SizedBox(
            width: 25, // fixed width to align votes column
            child: Align(
              alignment: Alignment.centerLeft,
              child: CustomText(
                votes ?? "",
                fontSize: 12,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.end,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget aboutItem() {
    return Container(
      //constraints: BoxConstraints(minHeight: 160,maxHeight: 300),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          HtmlWidget(
            productData!.data.first.details
                    .where((data) => data.title == "Product Description")
                    .first
                    .description ??
                '',
          ),
          // Row(
          //   children: [
          //     Expanded(
          //       child: titleVal(
          //         title: L10Helper.of(context).brand,
          //         val: "Mango",
          //       ),
          //     ),
          //     Expanded(
          //       child: titleVal(title: L10Helper.of(context).color, val: "Red"),
          //     ),
          //   ],
          // ),
          // const SizedBox(height: 8),
          // Row(
          //   children: [
          //     Expanded(
          //       child: titleVal(
          //         title: L10Helper.of(context).category,
          //         val: "Dress",
          //       ),
          //     ),
          //     Expanded(
          //       child: titleVal(
          //         title: L10Helper.of(context).material,
          //         val: "Viscose",
          //       ),
          //     ),
          //   ],
          // ),
          // const SizedBox(height: 8),
          // Row(
          //   children: [
          //     Expanded(
          //       child: titleVal(
          //         title: L10Helper.of(context).condition,
          //         val: "New",
          //       ),
          //     ),
          //     Expanded(
          //       child: titleVal(
          //         title: L10Helper.of(context).weight,
          //         val: "400g",
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget shipping() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 8),
          HtmlWidget(
            productData!.data.first.details
                    .where((data) => data.title == "Shipping Policy")
                    .first
                    .description ??
                '',
          ),

          // shippingText(
          //   "There May Be Slight Variations In The Colour Of The Product Received. "
          //   "This Can Be Attributed To Differences In Lighting conditions During Product Photography Or "
          //   "Variations In Device Screen Settings.",
          // ),
          // const SizedBox(height: 5),
          // shippingText(
          //   "The Size Of The Item May Differ Slightly (1-4 Cm)"
          //   " From The Stated Size Due To The Production Process.",
          // ),
          // const SizedBox(height: 5),
          // shippingText(
          //   "The Packaging Of The Product Received May "
          //   "Differ Between Online And In-Store Purchases, In Accordance With The Policies Of Each Individual"
          //   " Store.",
          // ),
          // const SizedBox(height: 5),
          // shippingText(
          //   "Shipping Fee According To The Courier’s Rate, Calculation Based On Kilogram Or Volume, "
          //   "Shipping Location And Service Type.",
          // ),
          // const SizedBox(height: 5),
          // shippingText(
          //   "Free Shipping Only Applies Based On Term & Conditions And May"
          //   " Change Without Prior Notice.",
          // ),
          // const SizedBox(height: 5),
          // Row(
          //   children: [
          //     circle(),
          //     const SizedBox(width: 8),
          //     Expanded(
          //       child: RichText(
          //         maxLines: 3,
          //         text: const TextSpan(
          //           text: "For More Information About Shipping, Go To ",
          //           style: TextStyle(fontSize: 14, color: AppColors.hintColor),
          //           children: [
          //             TextSpan(
          //               text: 'FAQ',
          //               style: TextStyle(
          //                 fontSize: 14,
          //                 decoration: TextDecoration.underline,
          //                 color: Color(0xFF4285F4),
          //               ),
          //             ),
          //           ],
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget shippingText(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        circle(),
        const SizedBox(width: 10),
        Expanded(
          child: CustomText(
            text,
            color: AppColors.darkTextColor,
            maxLines: 5,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget returnPolicy() {
    return Container(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 8),
            HtmlWidget(
              productData!.data.first.details
                      .where((data) => data.title == "Return Policy")
                      .first
                      .description ??
                  '',
            ),

            // shippingText(
            //   "Submission Of Return Shall Be Made No Later Than 2x24 Hours "
            //   "After Order Is Received By Customers",
            // ),
            // const SizedBox(height: 5),
            // shippingText("Items With 50% Discount Or More Cannot Be Returned"),
            // const SizedBox(height: 5),
            // shippingText("Certain Products Cannot Be Returned"),
            // const SizedBox(height: 5),
            // Row(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     circle(),
            //     const SizedBox(width: 8),
            //     Expanded(
            //       child: RichText(
            //         maxLines: 3,
            //         text: TextSpan(
            //           text:
            //               "For More Information About Product "
            //               "return, go to ",
            //           style: TextStyle(
            //             fontSize: 14,
            //             color: AppColors.textColor,
            //           ),
            //           children: [
            //             TextSpan(
            //               text: 'FAQ',
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 decoration: TextDecoration.underline,
            //                 color: AppColors.themeColor,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget productCard(int index, int lenngth) {
    RecommedndedData data = recommendedProductList[index];
    return Padding(
      padding: EdgeInsets.only(
        bottom: 10,
        left: index == 0 ? 15 : 0,
        right: lenngth - 1 == index ? 15 : 10,
      ),
      child: InkWell(
        hoverColor: AppColors.transparentColor,
        focusColor: AppColors.transparentColor,
        splashColor: AppColors.transparentColor,
        highlightColor: AppColors.transparentColor,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailScreen(
                productCode: data.code,
                categoryId: widget.categoryId,
              ),
            ),
          );
        },
        child: Container(
          width: 183,
          constraints: BoxConstraints(maxHeight: 400, minHeight: 300),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor.withOpacity(0.55),
                  offset: Offset(0, 3),
                  blurRadius: 3,
                  spreadRadius: 2,
                ),
              ],
              borderRadius: BorderRadius.circular(15),
              color: AppColors.whiteColor,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 140,
                  child: Stack(
                    children: [
                      Container(
                        height: 142,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                          color: AppColors.plpBg,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: CustomCachedNetwork(
                                height: 100,
                                imageUrl: data.image ?? '',
                                key: ValueKey(data.image ?? ''),
                                boxFit: BoxFit.contain,
                              ),
                              // Image.asset(
                              //   controller.productList[index]['image'],
                              //   height: 100,
                              // ),
                            ),
                          ],
                        ),
                      ),
                      Visibility(
                        visible:data.ribbonImage!=null ,
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Container(
                            width: 126,
                            child: CustomCachedNetwork(
                              imageUrl: data.ribbonImage ?? '',
                              key: ValueKey(data.ribbonImage),
                            ),
                            // decoration: const BoxDecoration(
                            //   color: AppColors.lightRedColor,
                            //   borderRadius: BorderRadius.only(
                            //     topLeft: Radius.circular(3.5),
                            //     topRight: Radius.circular(3.5),
                            //     bottomRight: Radius.circular(3.5),
                            //     bottomLeft: Radius.circular(6),
                            //   ),
                            // ),
                            // padding: const EdgeInsets.symmetric(
                            //   //  horizontal: 10,
                            //   vertical: 7,
                            // ),
                            // child: CustomText(
                            //   "Buy 2 or more get 20% off",
                            //   //controller.productList[index]['labelText'],
                            //   textAlign: TextAlign.center,
                            //   color: context.theme.primaryColor,
                            //   fontSize: 8,
                            //   fontWeight: FontWeight.w700,
                            // ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 5, bottom: 12),
                          child: GestureDetector(
                            onTap: () {
                              PDPPopUP.openBottomSheet(context);
                            },
                            child: Container(
                              height: 28,
                              width: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF000000).withOpacity(0.03),
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.add,
                                size: 19,
                                color: context.theme.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            data.brand ?? '-',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Image.asset(AppAssets.like, height: 19),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              data.name,
                              maxLines: 6,
                              fontWeight: FontWeight.w300,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Image.asset(
                            AppAssets.rate,
                            height: 14,
                            color: AppColors.ratingColor,
                          ),
                          const SizedBox(width: 5),
                          CustomText(
                            "5 | ",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            "5 items sold",
                            fontSize: 12,
                            color: AppColors.blueColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      exclusivePrice(),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          CustomText(
                            data.salePriceLabel ?? '-',
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 4),
                          Visibility(
                            visible: (data.discountLabel != null),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 0,
                              ),
                              decoration: BoxDecoration(
                                color: context.theme.primaryColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: CustomText(
                                "${data.discountLabel}%",
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Visibility(
                        visible: data.priceLabel != null,
                        child: CustomText(
                          data.priceLabel ?? '-',
                          textDecoration: TextDecoration.lineThrough,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: const Color(0xFF8B8989),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 9),
                //   child: Container(
                //     height: 20,
                //     child: ListView.separated(
                //       scrollDirection: Axis.horizontal,
                //       itemBuilder: (context, index) {
                //         return Container(
                //           height: 20,
                //           width: 20,
                //           decoration: BoxDecoration(
                //             shape: BoxShape.circle,
                //             border: Border.all(color: AppColors.blackColor),
                //             color: controller.colors[index],
                //           ),
                //         );
                //       },
                //       separatorBuilder: (BuildContext context, int index) {
                //         return SizedBox(width: 8);
                //       },
                //       itemCount: controller.colors.length,
                //     ),
                //   ),
                // ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
