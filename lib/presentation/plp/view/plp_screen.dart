import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/Pdp/view/pdp_screen.dart';
import 'package:map_club_new/presentation/category/controller/category_controller.dart';
import 'package:map_club_new/presentation/filter_menu/controller/filter_menu_controller.dart';
import 'package:map_club_new/presentation/filter_menu/view/filter_menu.dart';
import 'package:map_club_new/presentation/pep/view/pep_screen.dart';
import 'package:map_club_new/presentation/plp/controller/plp_controller.dart';
import 'package:map_club_new/presentation/plp/model/plp_data_model.dart';
import 'package:map_club_new/presentation/wishlist/controller/wishlist_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/common_cached_network.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:map_club_new/widgets/custom_text_field.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../widgets/Common_widget.dart';
import '../../../widgets/common_shimmer_widget.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/exclusive_price_widget.dart';
import '../../home/model/category_model.dart';
import '../../pdp_pop_up/view/pdp_pop_up.dart';
import '../../sorting_menu/view/sorting_menu_screen.dart';

class PlpScreen extends StatefulWidget {
  String? title;
  String? subCat;
  CategoryData? categoryData;
  List<CategoryData>? subCategoryList;
  String? url;

  PlpScreen({
    super.key,
    this.title,
    this.subCat,
    this.categoryData,
    this.url,
    this.subCategoryList,
  });

  @override
  State<PlpScreen> createState() => _PlpScreenState();
}

class _PlpScreenState extends State<PlpScreen> {
  PLPController controller = Get.put(PLPController());
  FilterMenuController filterMenuController = Get.put(FilterMenuController());
  WishListController wishListController = Get.put(WishListController());
  late AutoScrollController catController;
  late AutoScrollController subCatController;
  int catIndex = 0;
  int subCatIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    catController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.horizontal,

      suggestedRowHeight: 200,
    );
    subCatController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.horizontal,
      suggestedRowHeight: 200,
    );
    getData();
  }

  getData() {
    controller.selectedCat = widget.categoryData!.children
        .where((chil) => chil.name == widget.title)
        .first;
    if (controller.selectedCat!.children
        .where((data) => data.name == widget.subCat)
        .isNotEmpty) {
      if (controller.selectedCat!.children
          .where((data) => data.name == widget.subCat)
          .first
          .children
          .where((data) => data.url == widget.url)
          .isNotEmpty) {
        controller.selectedSubCat = controller.selectedCat!.children
            .where((data) => data.name == widget.subCat)
            .first
            .children
            .where((data) => data.url == widget.url)
            .first;
      }
    }

    controller.subCategory = List.from(widget.subCategoryList ?? []);
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((_) {
      controller.getPLPData(widget.url!, context, isInit: true);

      catIndex = widget.categoryData!.children.indexWhere(
        (chil) => chil.name == widget.title,
      );
      subCatIndex = controller.selectedCat!.children.indexWhere(
        (chil) => chil.name == widget.subCat,
      );
      print('index..${catIndex}');
      print('catIndex..${catIndex}');
      catController.scrollToIndex(
        catIndex,
        preferPosition: AutoScrollPosition.middle,
      );
      subCatController.scrollToIndex(
        subCatIndex,
        preferPosition: AutoScrollPosition.middle,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        isLike: true,
        elevation: 0.6,
        isCart: true,
        title: "${widget.title!}'s ${widget.subCat}",
      ),
      body: GetBuilder<PLPController>(
        id: 'isLoading',
        builder: (controller) {
          return (controller.isLoading)
              ? shimmerWidget()
              : GetBuilder<PLPController>(
                  id: 'filterMenuOpened',
                  builder: (controller) {
                    return Stack(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 55,
                              decoration: const BoxDecoration(
                                color: AppColors.whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFFF3F2EE),
                                    blurRadius: 2,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: GetBuilder<PLPController>(
                                      id: 'sorting',
                                      builder: (controller) {
                                        return SortingMenuOption(
                                          offset: Offset(-50, 40),
                                          selectedSorting:
                                              controller.selectedSortion,

                                          onSelected: (val) {
                                            controller.selectedSortion = val;
                                            controller.update(['sorting']);
                                            controller.getPLPData(
                                              widget.url!,
                                              context,
                                              isFilter: true,
                                            );
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              CustomText(
                                                L10Helper.of(context).sort,
                                                color: const Color(0xFF434343),
                                                fontSize: 12.sp,
                                              ),
                                              const SizedBox(width: 12),
                                              Image.asset(
                                                AppAssets.sort,
                                                height: 13.sp,
                                                color: const Color(0xFF434343),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  const VerticalDivider(
                                    color: AppColors.dividerColor,
                                    width: 1,
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 55,
                                      color: (controller.isFilterMenuOpened)
                                          ? AppColors.lightBgColor
                                          : AppColors.whiteColor,

                                      child: GestureDetector(
                                        onTap: () {
                                          controller.isFilterMenuOpened = true;
                                          controller.update([
                                            'filterMenuOpened',
                                          ]);
                                          // showAnimatedFilterMenu(context);
                                          // Get.bottomSheet(FilterMenu(), isScrollControlled: true);
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            CustomText(
                                              L10Helper.of(context).filters,
                                              color:
                                                  (controller
                                                      .isFilterMenuOpened)
                                                  ? AppColors.themeColor
                                                  : AppColors.darkTextColor,
                                              fontSize: 12.sp,
                                            ),
                                            const SizedBox(width: 15),
                                            Image.asset(
                                              AppAssets.filter,
                                              height: 14.sp,
                                              color:
                                                  (controller
                                                      .isFilterMenuOpened)
                                                  ? AppColors.themeColor
                                                  : AppColors.darkTextColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 42,
                              padding: EdgeInsets.symmetric(horizontal: 18),
                              child: ListView.separated(
                                separatorBuilder: (context, index) {
                                  return SizedBox(width: 23);
                                },
                                controller: catController,
                                itemCount: widget.categoryData!.children.length,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return AutoScrollTag(
                                    key: ValueKey(index),
                                    controller: catController,
                                    index: index,
                                    child: GestureDetector(
                                      onTap: () {
                                        catController.scrollToIndex(
                                          index,
                                          preferPosition:
                                              AutoScrollPosition.middle,
                                        );
                                        subCatController.scrollToIndex(
                                          0,
                                          preferPosition:
                                              AutoScrollPosition.middle,
                                        );
                                        controller.selectedCat = widget
                                            .categoryData!
                                            .children[index];
                                        if (controller
                                            .selectedCat!
                                            .children
                                            .isNotEmpty) {
                                          controller.subCategory = controller
                                              .selectedCat!
                                              .children
                                              .first
                                              .children;
                                          controller.selectedSubCat = controller
                                              .selectedCat!
                                              .children
                                              .first
                                              .children
                                              .first;
                                        } else {
                                          controller.subCategory.clear();
                                          controller.selectedSubCat = null;
                                        }

                                        controller.update(['categories']);
                                        controller.update(['subCat']);
                                      },
                                      child: GetBuilder<PLPController>(
                                        id: 'categories',
                                        builder: (controller) {
                                          return Container(
                                            decoration: BoxDecoration(
                                              border: Border(
                                                bottom: BorderSide(
                                                  color:
                                                      (controller.selectedCat ==
                                                          widget
                                                              .categoryData!
                                                              .children[index])
                                                      ? AppColors.themeColor
                                                      : AppColors
                                                            .transparentColor,
                                                ),
                                              ),
                                            ),
                                            constraints: BoxConstraints(
                                              minWidth: 50,
                                              maxWidth: 200,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                CustomText(
                                                  textAlign: TextAlign.center,
                                                  capitalizeEachWord(
                                                    widget
                                                            .categoryData!
                                                            .children[index]
                                                            .name ??
                                                        '',
                                                  ),
                                                  fontSize: 14,
                                                  color:
                                                      (controller.selectedCat ==
                                                          widget
                                                              .categoryData!
                                                              .children[index])
                                                      ? AppColors.themeColor
                                                      : AppColors.textColor,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: 12),
                            Visibility(
                              visible: controller.subCategory.isNotEmpty,
                              child: GetBuilder<PLPController>(
                                id: 'categories',
                                builder: (controller) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height: 40,
                                          child: ListView.separated(
                                            controller: subCatController,
                                            scrollDirection: Axis.horizontal,
                                            itemCount:
                                                controller.subCategory.length,
                                            itemBuilder: (context, index) {
                                              return GetBuilder<PLPController>(
                                                id: 'subCat',
                                                builder: (controller) {
                                                  return AutoScrollTag(
                                                    key: ValueKey(index),
                                                    controller:
                                                        subCatController!,
                                                    index: index,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        subCatController!
                                                            .scrollToIndex(
                                                              index,
                                                              preferPosition:
                                                                  AutoScrollPosition
                                                                      .middle,
                                                            );
                                                        controller
                                                                .selectedSubCat =
                                                            controller
                                                                .subCategory[index];
                                                        controller.update([
                                                          'subCat',
                                                        ]);
                                                      },
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              horizontal: 20,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color: AppColors
                                                              .whiteColor,
                                                          border: Border.all(
                                                            color:
                                                                (controller
                                                                        .selectedSubCat ==
                                                                    controller
                                                                        .subCategory[index])
                                                                ? context
                                                                      .theme
                                                                      .primaryColor
                                                                : AppColors
                                                                      .lightBorderColorColor,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                        ),
                                                        child: Center(
                                                          child: CustomText(
                                                            controller
                                                                .subCategory[index]
                                                                .name,
                                                            fontSize: 12,
                                                            color:
                                                                (controller
                                                                        .selectedSubCat ==
                                                                    controller
                                                                        .subCategory[index])
                                                                ? context
                                                                      .theme
                                                                      .primaryColor
                                                                : AppColors
                                                                      .textColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                            separatorBuilder:
                                                (
                                                  BuildContext context,
                                                  int index,
                                                ) {
                                                  return const SizedBox(
                                                    width: 8,
                                                  );
                                                },
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            Expanded(
                              child: Stack(
                                children: [
                                  SingleChildScrollView(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 15,
                                      ),
                                      child: Column(
                                        children: [
                                          productList(),

                                          titleAndViewAll(
                                            title: L10Helper.of(
                                              context,
                                            ).youMayAlsoLike,
                                            isSubTitle: false,
                                            function: () {},
                                          ),
                                          SizedBox(height: 12),
                                          SizedBox(
                                            height: 344,
                                            child: ListView.separated(
                                              shrinkWrap: true,
                                              itemCount: 5,
                                              scrollDirection: Axis.horizontal,
                                              itemBuilder: (context, index) {
                                                return Container(
                                                  height: 285,
                                                  child: productCard1(index),
                                                );
                                              },
                                              separatorBuilder:
                                                  (
                                                    BuildContext context,
                                                    int index,
                                                  ) {
                                                    return const SizedBox(
                                                      width: 12,
                                                    );
                                                  },
                                            ),
                                          ),
                                          SizedBox(height: 15),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible: controller.plpDataList.isNotEmpty,
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          right: 15,
                                        ),
                                        child: InkWell(
                                          onTap: () {
                                            Get.to(
                                              () => PEPScreen(
                                                category:
                                                    controller.selectedCat,
                                                subCategory:
                                                    controller.selectedSubCat,
                                                categoryData:
                                                    widget.categoryData,
                                              ),
                                            );
                                          },
                                          child: RippleAnimation(
                                            color: AppColors.themeColor,
                                            delay: const Duration(seconds: 1),
                                            repeat: true,
                                            minRadius: 10,
                                            maxRadius: 20,
                                            ripplesCount: 4,
                                            duration: const Duration(
                                              seconds: 3,
                                            ),
                                            child: Image.asset(
                                              AppAssets.plpSearch,
                                              height: 48,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        (controller.isFilterMenuOpened)
                            ? Align(
                                alignment: Alignment.bottomCenter,
                                child: FilterMenu(
                                  onClose: () {
                                    controller.isFilterMenuOpened = false;
                                    controller.update(['filterMenuOpened']);
                                  },
                                  onApply: () {
                                    controller.isLoading = true;
                                    controller.update(['isLoading']);
                                    controller.getPLPData(
                                      widget.url!,
                                      context,
                                      isInit: false,
                                      isFilter: true,
                                    );
                                    controller.isFilterMenuOpened = false;
                                    controller.update(['filterMenuOpened']);
                                  },
                                ),
                              )
                            : Container(height: 0, width: 0),
                      ],
                    );
                  },
                );
        },
      ),
    );
  }

  Widget productCard(Product productData, int index) {
    print('index....${productData.selectedColor}');

    ColorData? colorData;
    if (productData.colors.isNotEmpty) {
      colorData =
          controller.plpDataList[index].colors[productData.selectedColor ?? 0];
    }
    Product data = productData;
    return Padding(
      padding: EdgeInsets.only(
        left: index % 2 == 0 ? 0 : 5,
        right: index % 2 == 0 ? 5 : 0,
        bottom: 15,
      ),
      child: GestureDetector(
        onTap: () {
          Get.to(
            () => ProductDetailScreen(
              categoryId: controller.searchCode,
              productCode: productData.productCode,
            ),
          );
        },
        child: Container(
          width: 180,
          constraints: BoxConstraints(maxHeight: 500, minHeight: 206),
          // height: 332,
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
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 100,
                                      child: CustomCachedNetwork(
                                        key: ValueKey(
                                          (colorData != null)
                                              ? colorData.mobileImages.first
                                              : (data.mobileImages.isNotEmpty)
                                              ? data.mobileImages.first
                                              : '',
                                        ),
                                        imageUrl: (colorData != null)
                                            ? colorData.mobileImages.first
                                            : (data.mobileImages.isNotEmpty)
                                            ? data.mobileImages.first
                                            : '',
                                        boxFit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              // Image.asset(
                              //   productData['image'],
                              //   height: 100,
                              // ),
                            ),
                          ],
                        ),
                      ),
                      Visibility(
                        visible: data.ribbonImage != null,
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Container(
                            constraints: BoxConstraints(
                              minWidth: 118,
                              maxWidth: 126,
                            ),
                            child: CustomCachedNetwork(
                              key: ValueKey(data.ribbonImage),
                              imageUrl: data.ribbonImage,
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
                            //   // productData['labelText'],
                            //   textAlign: TextAlign.center,
                            //   color: context.theme.primaryColor,
                            //   fontSize: (2.1).w,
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
                          Expanded(
                            child: CustomText(
                              data.brandName ?? "-",
                              maxLines: 6,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 6),
                          InkWell(
                            onTap: () {
                              if (!productData.favorite!) {
                                wishListController.addToWishlist(
                                  context: context,
                                  productId: data.productCode,
                                  function: () {
                                    productData.favorite = true;
                                    controller.update(['colorChange']);
                                  },
                                );
                              } else {
                                wishListController.removeFromWishList(
                                  context: context,
                                  productId: data.productCode,
                                  function: () {
                                    productData.favorite = false;
                                    controller.update(['colorChange']);
                                  },
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: (data.favorite ?? false)
                                  ? Image.asset(AppAssets.likeFill, height: 20)
                                  : Image.asset(AppAssets.like, height: 16),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              data.productName,
                              maxLines: 2,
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
                            "3.0 | ",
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
                            data.salePriceLabel,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 4),
                          Visibility(
                            visible: data.discountLabel != null,
                            child: Container(
                              height: 17,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 0,
                              ),
                              decoration: BoxDecoration(
                                color: context.theme.primaryColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Center(
                                child: CustomText(
                                  "${data.discountLabel}",
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      CustomText(
                        data.listPriceLabel ?? '-',
                        textDecoration: TextDecoration.lineThrough,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: const Color(0xFF8B8989),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Container(
                    height: 20,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, indexColor) {
                        ColorData color = data.colors[indexColor];
                        return InkWell(
                          highlightColor: AppColors.transparentColor,
                          splashColor: AppColors.transparentColor,
                          focusColor: AppColors.transparentColor,
                          hoverColor: AppColors.transparentColor,
                          onTap: () {
                            print("inddex.......... ${indexColor}");
                            productData.selectedColor = indexColor;
                            controller.update(['colorChange']);
                          },
                          child: Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.blackColor),
                              color: hexToColor(color.colorHex ?? ''),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(width: 8);
                      },
                      itemCount: data.colors.length,
                    ),
                  ),
                ),
                SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget productCard1(int index) {
    print('index/........ $index ==== ${(index % 2)}');
    return Padding(
      padding: EdgeInsets.only(left: index == 0 ? 5 : 0, bottom: 15),
      child: GestureDetector(
        onTap: () {
          Get.to(() => ProductDetailScreen());
        },
        child: Container(
          width: 180,
          height: 335,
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
                              child: Image.asset(
                                controller.productList[index]['image'],
                                height: 100,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Container(
                          constraints: BoxConstraints(
                            minWidth: 118,
                            maxWidth: 126,
                          ),
                          decoration: const BoxDecoration(
                            color: AppColors.lightRedColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(3.5),
                              topRight: Radius.circular(3.5),
                              bottomRight: Radius.circular(3.5),
                              bottomLeft: Radius.circular(6),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            //  horizontal: 10,
                            vertical: 7,
                          ),
                          child: CustomText(
                            controller.productList[index]['labelText'],
                            textAlign: TextAlign.center,
                            color: context.theme.primaryColor,
                            fontSize: (2.1).w,
                            fontWeight: FontWeight.w700,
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
                            controller.productList[index]['title'],
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Image.asset(AppAssets.like, height: 16),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              controller.productList[index]['subTitle'],
                              maxLines: 2,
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
                            "${controller.productList[index]['rating']} | ",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            "${controller.productList[index]['sold']} items sold",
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
                            "Rp" + controller.productList[index]['price'],
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 4),
                          Container(
                            height: 17,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 0,
                            ),
                            decoration: BoxDecoration(
                              color: context.theme.primaryColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Center(
                              child: CustomText(
                                "${controller.productList[index]['discount']}% + 30%",
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      CustomText(
                        "Rp" + controller.productList[index]['price'],
                        textDecoration: TextDecoration.lineThrough,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: const Color(0xFF8B8989),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Container(
                    height: 20,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.blackColor),
                            color: controller.colors[index],
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(width: 8);
                      },
                      itemCount: controller.colors.length,
                    ),
                  ),
                ),
                SizedBox(height: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget shimmerWidget() {
    return CommonShimmerWidget(
      height: Get.height,
      width: Get.width,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(color: AppColors.textColor, height: 55),
              ),
              SizedBox(width: 5),
              Expanded(
                child: Container(color: AppColors.textColor, height: 55),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            height: 42,
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(width: 10);
              },
              controller: catController,
              itemCount: 10,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  width: 120,
                  decoration: BoxDecoration(
                    color: AppColors.blackColor,
                    border: Border(
                      bottom: BorderSide(
                        color:
                            (controller.selectedCat ==
                                widget.categoryData!.children[index])
                            ? AppColors.themeColor
                            : AppColors.transparentColor,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    controller: subCatController,
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 100,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          border: Border.all(
                            color: AppColors.lightBorderColorColor,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(width: 8);
                    },
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    Wrap(
                      children: [
                        for (int index = 0; index < 10; index++) ...[
                          Container(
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
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget productList() {
    return (controller.plpDataList.isEmpty)
        ? Container(
            height: 150,
            child: Center(
              child: CustomText(
                L10Helper.of(context).sorryNoResultsWereFound,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.darkTextColor,
              ),
            ),
          )
        : Column(
            children: [
              Wrap(
                children: [
                  for (
                    int index = 0;
                    index < controller.plpDataList.length;
                    index++
                  ) ...[
                    Container(
                      width: (Get.width - 30) / 2,
                      child: GetBuilder<PLPController>(
                        id: 'colorChange',
                        builder: (controller) {
                          return productCard(
                            controller.plpDataList[index],
                            index,
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    GetBuilder<PLPController>(
                      id: 'isPageLoading',
                      builder: (controller) {
                        return CustomButton(
                          isLoading: controller.isPageLoading,
                          text: L10Helper.of(context).viewMore,
                          onPressed: () {
                            controller.page++;
                            controller.pdpSearch(context, isPagination: true);
                          },
                          color: AppColors.whiteColor,
                          textColor: AppColors.themeColor,
                          borderColor: AppColors.themeColor,
                          isBorder: true,
                        );
                      },
                    ),
                    SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          );
  }
}
