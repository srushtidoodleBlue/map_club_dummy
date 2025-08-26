import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/dashboard/controller/dashboard_controller.dart';
import 'package:map_club_new/presentation/dashboard/view/dash_board_screen.dart';
import 'package:map_club_new/presentation/wishlist/controller/wishlist_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/common_shimmer_widget.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../widgets/common_cached_network.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_function.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../Pdp/view/pdp_screen.dart';
import '../../cart/view/cart_screen.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../model/wish_list_model.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  final WishListController controller = Get.put(WishListController());
  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );

  @override
  void initState() {
    super.initState();
    controller.getWishList(context, isInit: true);
  }

  Future<void> _onRefresh() async {
    try {
      controller.page = 1;
      controller.isMore = true;
      controller.productList.clear();
      await controller.getWishList(context, isInit: true);
      _refreshController.refreshCompleted();
    } catch (e) {
      _refreshController.refreshFailed();
    }
  }

  Future<void> _onLoading() async {
    if (!controller.isMore) {
      _refreshController.loadNoData();
      return;
    }
    try {
      controller.page++;
      await controller.getWishList(context, isInit: false);
      if (controller.isMore) {
        _refreshController.loadComplete();
      } else {
        _refreshController.loadNoData();
      }
    } catch (e) {
      _refreshController.loadFailed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFAF6),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(68),
        child: AppBar(
          surfaceTintColor: AppColors.whiteColor,
          backgroundColor: AppColors.whiteColor,
          leadingWidth: 40,
          actions: [
            cartCount(),
            const SizedBox(width: 8),
            Image.asset(AppAssets.location, height: 25),
            const SizedBox(width: 10),
          ],
          leading: const Padding(
            padding: EdgeInsets.only(left: 10),
            child: Icon(
              Icons.arrow_back_rounded,
              size: 20,
              color: AppColors.blackColor,
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(L10Helper.of(context).wishList, fontSize: 16),
            ],
          ),
          titleSpacing: 5,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(00),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 47, bottom: 10),
                child: GetBuilder<WishListController>(
                  id: 'isLoading',
                  builder: (controller) {
                    return CustomText(
                      "${controller.totalCount} ${L10Helper.of(context).items}",
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: GetBuilder<WishListController>(
          id: "isLoading",
          builder: (controller) {
            if (controller.isLoading) {
              return shimmerWidget();
            }

            if (controller.productList.isEmpty) {
              return Container(
                height: Get.height * 0.7,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        L10Helper.of(context).youDontHaveAnything,
                        fontSize: 15,
                        color: AppColors.lightBlack,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),
                      CustomButton(
                        width: Get.width * 0.7,
                        text: L10Helper.of(context).startShopping,
                        onPressed: () {
                          Get.offAll(() => DashBoardScreen());
                        },
                      ),
                    ],
                  ),
                ),
              );
            }

            return GetBuilder<WishListController>(
              id: 'updateWishList',
              builder: (controller) {
                print('is more.... ${controller.isMore}');
                return SmartRefresher(
                  enablePullDown: true,
                  enablePullUp: controller.isMore,
                  controller: _refreshController,
                  onRefresh: _onRefresh,
                  footer: CustomFooter(
                    builder: (BuildContext context, LoadStatus? mode) {
                      if (mode == LoadStatus.loading) {
                        return const SizedBox(
                          height: 55,
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),

                  onLoading: _onLoading,
                  child: SingleChildScrollView(
                    //physics: const AlwaysScrollableScrollPhysics(),
                    child: Wrap(
                      children: [
                        for (
                          int index = 0;
                          index < controller.productList.length;
                          index++
                        ) ...[
                          SizedBox(
                            width: (Get.width) / 2,
                            child: productCard(
                              controller.productList[index],
                              index,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget shimmerWidget() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Wrap(
              children: [
                for (int index = 0; index < 10; index++) ...[
                  CommonShimmerWidget(
                    child: Container(
                      width: (Get.width - 30) / 2,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: index % 2 == 0 ? 0 : 5,
                          right: index % 2 == 0 ? 5 : 0,
                          bottom: 15,
                        ),
                        child: Container(
                          height: 243,
                          decoration: BoxDecoration(
                            color: AppColors.textColor,
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget productCard(Product productData, int index) {
    return Padding(
      padding: EdgeInsets.only(
        left: index % 2 == 0 ? 10 : 6,
        right: index % 2 == 0 ? 6 : 10,
        bottom: 15,
      ),
      child: GestureDetector(
        onTap: () {
          Get.to(
            () => ProductDetailScreen(
              categoryId: '',
              productCode: productData.code,
            ),
          );
        },
        child: Container(
          width: 180,
          constraints: const BoxConstraints(maxHeight: 500, minHeight: 206),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor.withOpacity(0.55),
                  offset: const Offset(0, 3),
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
                        child: Center(
                          child: CustomCachedNetwork(
                            key: ValueKey(productData.images.first),
                            imageUrl: productData.images.first,
                            boxFit: BoxFit.contain,
                          ),
                        ),
                      ),
                      // Ribbon
                      Visibility(
                        visible: productData.ribbonImage != null,
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: CustomCachedNetwork(
                            key: ValueKey(productData.ribbonImage),
                            imageUrl: productData.ribbonImage,
                          ),
                        ),
                      ),
                      // + button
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
                                    color: const Color(
                                      0xFF000000,
                                    ).withOpacity(0.03),
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 3),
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        productData.brandName ?? "-",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      const SizedBox(height: 5),
                      CustomText(
                        productData.name ?? '-',
                        maxLines: 2,
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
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
                            "3.0 | ",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            "5 items sold",
                            fontSize: 12,
                            color: AppColors.blueColor,
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      exclusivePrice(),
                      const SizedBox(height: 4),
                      CustomText(
                        productData.salePriceLabel,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      CustomText(
                        productData.priceLabel,
                        textDecoration: TextDecoration.lineThrough,
                        fontSize: 12,
                        color: const Color(0xFF8B8989),
                      ),
                      const SizedBox(height: 10),
                      CustomButton(
                        height: 35,
                        text: L10Helper.of(context).moveToCart,
                        onPressed: () {
                          controller
                              .addToCart(
                                context: context,
                                qty: 1,
                                productCode: productData.code,
                                skuCode: productData.skus.first.code,
                              );

                        },
                        fontWeight: FontWeight.w700,
                        color: AppColors.whiteColor,
                        isBorder: true,
                        fontSize: 13.5,
                        textColor: AppColors.themeColor,
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
