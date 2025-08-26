import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/widgets/common_cached_network.dart';
import 'package:map_club_new/widgets/custom_button.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:sizer/sizer.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../plp/model/plp_data_model.dart';
import '../controller/filter_menu_controller.dart';

class FilterMenu extends StatefulWidget {
  final VoidCallback? onClose;
  final VoidCallback? onApply;

  const FilterMenu({super.key, this.onClose, this.onApply});

  @override
  State<FilterMenu> createState() => _FilterMenuState();
}

class _FilterMenuState extends State<FilterMenu>
    with SingleTickerProviderStateMixin {
  FilterMenuController controller = Get.put(FilterMenuController());
  final ScrollController _outerScrollController =
      ScrollController(); // 👈 outer scroll

  final ScrollController _scrollControllerBrands = ScrollController();
  final ScrollController _scrollControllerColors = ScrollController();
  final ScrollController _scrollControllerSize = ScrollController();

  final ScrollController _scrollControllerDisc = ScrollController();
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1), // bottom
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward(); // animate in
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollControllerBrands.dispose();
    _scrollControllerDisc.dispose();
    _outerScrollController.dispose(); // dispose outer scroll

    super.dispose();
  }

  void _closeMenu() {
    _controller.reverse().then((_) {
      widget.onClose?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        height: Get.height - 150,
        width: Get.width,
        decoration: const BoxDecoration(
          color: AppColors.lightBgColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: true, // important!
          body: PrimaryScrollController(
            controller: _outerScrollController,
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.only(top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  categoryFilter(context),
                  const Divider(color: Color(0xFFEEEEEE), thickness: 0.5),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        brandFilter(context),
                        const Divider(color: Color(0xFFEEEEEE), thickness: 0.5, height: 1),
                        colorFilter(context),
                        const Divider(color: Color(0xFFEEEEEE), thickness: 0.5, height: 1),
                        sizeFilter(context),
                      ],
                    ),
                  ),

                  const Divider(color: Color(0xFFEEEEEE), thickness: 0.5, height: 1),
                  priceFilter(context),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        const Divider(color: Color(0xFFEEEEEE), thickness: 0.5),
                        discountFilter(context),
                        const Divider(color: Color(0xFFEEEEEE), thickness: 0.5),
                        const SizedBox(height: 80), // give space above buttons
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 👇 This stays fixed at the bottom
          bottomNavigationBar: Padding(
            padding: EdgeInsets.only(
              left: 15,
              right: 15,
              bottom: MediaQuery.of(context).viewInsets.bottom + 10, // move above keyboard
            ),
            child: btnRow(),
          ),
        ),
      ),
    );


  }

  Widget btnRow() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            Expanded(
              child: CustomButton(
                text: L10Helper.of(context).cancel,
                onPressed: () {
                  widget.onClose!();
                },
                color: AppColors.whiteColor,
                height: 40,
                borderColor: AppColors.themeColor,
                isBorder: true,
                textColor: AppColors.themeColor,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: CustomButton(
                text: L10Helper.of(context).apply,
                onPressed: () {
                  widget.onApply!();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget scrollableListWithOverscroll({
    required ScrollController controller,
    required int itemCount,
    required IndexedWidgetBuilder itemBuilder,
    required BuildContext context,
    required ScrollController outerScrollController,
  }) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxHeight: 200, // 👈 grow until 200, then scroll
      ),
      child: ScrollbarTheme(
        data: ScrollbarThemeData(
          thumbColor: MaterialStateProperty.all(
            AppColors.lightBorderColorColor,
          ),
          thickness: MaterialStateProperty.all(8),
          radius: const Radius.circular(10),
          thumbVisibility: MaterialStateProperty.all(true),
        ),
        child: Scrollbar(
          controller: controller,
          interactive: true,
          thickness: 2,
          thumbVisibility: true,
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is OverscrollNotification) {
                final isAtTop =
                    controller.offset <= controller.position.minScrollExtent &&
                    notification.overscroll < 0;
                final isAtBottom =
                    controller.offset >= controller.position.maxScrollExtent &&
                    notification.overscroll > 0;

                if (isAtTop || isAtBottom) {
                  outerScrollController.jumpTo(
                    outerScrollController.offset + notification.overscroll,
                  );
                  return true;
                }
              }
              return false;
            },
            child: ListView.separated(
              controller: controller,
              shrinkWrap: true,
              // 👈 critical for "content size until maxHeight"
              physics: const ClampingScrollPhysics(),
              itemCount: itemCount,
              itemBuilder: itemBuilder,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
            ),
          ),
        ),
      ),
    );
  }

  Widget title({String? title}) {
    return Row(
      children: [CustomText(title!, fontSize: 15, fontWeight: FontWeight.w500)],
    );
  }

  Widget priceFilter(BuildContext context) {
    return Stack(
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.only(left: 0, right: 15),
            // Remove right padding
            childrenPadding: const EdgeInsets.only(right: 0, left: 0),
            // Optional
            minTileHeight: 30,

            backgroundColor: AppColors.transparentColor,
            initiallyExpanded: true,
            iconColor: AppColors.blackColor,
            title: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: title(title: L10Helper.of(context).price),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: CustomTextField(
                  borderColor: AppColors.lightBorderColorColor,
                  height: 38,
                  topPadding: 6.5,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: Image.asset(
                      AppAssets.search2,
                      height: 17,
                      color: AppColors.darkTextColor,
                    ),
                  ),
                  controller.searchPriceController,
                  hintText: L10Helper.of(context).searchByPrice,
                  keyName: "search_price",
                  fillColor: AppColors.whiteColor,
                  isFilled: true,
                  radius: 30,
                ),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.only(top: 0),
                child: SfRangeSliderTheme(
                  data: const SfRangeSliderThemeData(
                    activeTrackColor: AppColors.themeColor,
                    inactiveTrackColor: AppColors.lightGrey,
                    thumbColor: AppColors.themeColor,
                    // thumbStrokeColor: AppColors.whiteColor,
                    thumbStrokeWidth: 1,
                    activeDividerStrokeWidth: 3,
                    inactiveDividerStrokeWidth: 3,
                    activeTrackHeight: 4,
                    thumbRadius: 8,
                    inactiveTrackHeight: 4,
                    overlayColor: Colors.transparent,
                  ),
                  child: GetBuilder<FilterMenuController>(
                    id: 'price',
                    builder: (controller) {
                      return SfRangeSlider(
                        // activeColor: AppColors.purple6,
                        min: controller.minPrice,
                        stepSize: 1,
                        inactiveColor: AppColors.unselectedColor,
                        max: controller.maxPrice,
                        values: controller.priceValue,
                        interval: 10,
                        showTicks: false,
                        showLabels: false,
                        enableTooltip: false,
                        shouldAlwaysShowTooltip: false,
                        tooltipShape: const SfPaddleTooltipShape(),
                        minorTicksPerInterval: 1,
                        onChanged: (SfRangeValues values) {
                          controller.priceValue = values;
                          controller.update(['price']);
                        },
                      );
                    },
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 0, right: 15, left: 15),
                child: GetBuilder<FilterMenuController>(
                  id: "price",
                  builder: (controller) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: const Color(0xFF8B8B8B)),
                          ),
                          child: CustomText(
                            "RS.${double.parse(controller.priceValue.start.toString()).toStringAsFixed(3)}",
                            color: const Color(0xFF8B8B8B),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Container(
                          height: 1,
                          width: 8,
                          color: const Color(0xFF8B8B8B),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: const Color(0xFF8B8B8B)),
                          ),
                          child: CustomText(
                            "RS.${double.parse(controller.priceValue.end.toString()).toStringAsFixed(3)}",
                            color: const Color(0xFF8B8B8B),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget brandFilter(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.only(left: 0, right: 0, bottom: 3),
            childrenPadding: const EdgeInsets.only(right: 0, left: 0),
            backgroundColor: AppColors.transparentColor,
            minTileHeight: 30,
            initiallyExpanded: true,
            iconColor: AppColors.blackColor,
            title: title(title: L10Helper.of(context).brands),
            children: [
              CustomTextField(
                borderColor: AppColors.lightBorderColorColor,
                height: 38,
                onChanged: (val) {
                  List<FilterDatum> list = List.from(controller.allBrands);
                  if (val.isNotEmpty) {
                    controller.brands = list
                        .where(
                          (data) => data.name!.toLowerCase().startsWith(
                            val.toLowerCase(),
                          ),
                        )
                        .toSet()
                        .toList();
                  } else {
                    controller.brands = List.from(list);
                  }

                  controller.update(['brand']);
                },
                topPadding: 6.5,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Image.asset(
                    AppAssets.search2,
                    height: 17,
                    color: AppColors.darkTextColor,
                  ),
                ),
                controller.searchBrandController,
                hintText: L10Helper.of(context).searchBrandByName,
                keyName: "search_brand",
                fillColor: AppColors.whiteColor,
                isFilled: true,
                radius: 30,
              ),
              const SizedBox(height: 11),
              SizedBox(
                // height: 200,
                child: GetBuilder<FilterMenuController>(
                  id: 'brand',
                  builder: (controller) {
                    return scrollableListWithOverscroll(
                      outerScrollController: _outerScrollController,
                      controller: _scrollControllerBrands,
                      itemCount: controller.brands.length,
                      context: context,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            if (controller.brands[index].name=="All") {
                              if (controller.selectedBrand.length ==
                                  controller.brands.length) {
                                controller.selectedBrand.clear();
                              } else {
                                controller.selectedBrand.clear();
                                controller.selectedBrand.addAll(
                                  controller.brands,
                                );
                              }
                            } else {
                              final value = controller.brands[index];
                              controller.selectedBrand.contains(value)
                                  ? controller.selectedBrand.remove(value)
                                  : controller.selectedBrand.add(value);
                            }

                            controller.update(['brand']);
                          },
                          child: Row(
                            children: [
                              Image.asset(
                                (controller.selectedBrand.contains(
                                      controller.brands[index],
                                    )
                                    ? AppAssets.checkBox
                                    : AppAssets.unCheckBox),
                                height: 15,
                                width: 15,
                              ),
                              // Icon(
                              //   controller.selectedBrand.contains(
                              //         controller.brands[index],
                              //       )
                              //       ? Icons.check_box_outlined
                              //       : Icons.check_box_outline_blank_rounded,
                              //   size: 20,
                              //   color:
                              //       controller.selectedBrand.contains(
                              //         controller.brands[index],
                              //       )
                              //       ? AppColors.themeColor
                              //       : AppColors.textColor,
                              // ),
                              SizedBox(width: 10),
                              CustomText(
                                controller.brands[index].name ?? '-',
                                fontSize: 12,
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    );
  }

  Widget sizeFilter(BuildContext context) {
    print('size length......${controller.size.length}');
    return Column(
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.only(left: 0, right: 0, bottom: 3),
            childrenPadding: const EdgeInsets.only(right: 0, left: 0),
            backgroundColor: AppColors.transparentColor,
            minTileHeight: 30,
            initiallyExpanded: true,
            iconColor: AppColors.blackColor,
            title: title(title: L10Helper.of(context).size),
            children: [
              CustomTextField(
                borderColor: AppColors.lightBorderColorColor,
                height: 38,
                topPadding: 6.5,
                onChanged: (val) {
                  List<FilterDatum> list = List.from(controller.allSize);
                  if (val.isNotEmpty) {
                    controller.size = list
                        .where(
                          (data) => data.name!.toLowerCase().startsWith(
                        val.toLowerCase(),
                      ),
                    )
                        .toSet()
                        .toList();
                  } else {
                    controller.size = List.from(list);
                  }

                  controller.update(['size']);
                },
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Image.asset(
                    AppAssets.search2,
                    height: 17,
                    color: AppColors.darkTextColor,
                  ),
                ),
                controller.searchSizeController,
                hintText: L10Helper.of(context).searchBySize,
                keyName: "search_size",
                fillColor: AppColors.whiteColor,
                isFilled: true,
                radius: 30,
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
                height: 42,
                width: Get.width,
                decoration: BoxDecoration(
                  color: const Color(0xFFEBEBEB),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: ListView.separated(
                  separatorBuilder: (_, __) => const SizedBox(width: 0),
                  shrinkWrap: true,
                  itemCount: controller.sizeMenuTab.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        controller.selectedTab = controller.sizeMenuTab[index];
                        controller.update(['SizeMenuTab']);
                      },
                      child: GetBuilder<FilterMenuController>(
                        id: 'SizeMenuTab',
                        builder: (controller) {
                          final isSelected =
                              controller.selectedTab ==
                              controller.sizeMenuTab[index];
                          return Container(
                            width: (Get.width - 46) / 4,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.whiteColor
                                  : AppColors.transparentColor,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.blackColor
                                    : AppColors.transparentColor,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Center(
                              child: CustomText(
                                controller.sizeMenuTab[index],
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 11),

              GetBuilder<FilterMenuController>(
                id: 'size',
                builder: (controller) {
                  return Wrap(
                    alignment: WrapAlignment.start,
                    children: [
                      for (int i = 0; i < controller.size.length; i++) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 5,
                          ),
                          child: InkWell(
                            onTap: () {

                              {
                                final value = controller.size[i];
                                controller.selectedSize.contains(value)
                                    ? controller.selectedSize.remove(value)
                                    : controller.selectedSize.add(value);
                              }

                              controller.update(['size']);
                            },
                            child: Container(
                              height: 32,
                              constraints: BoxConstraints(
                                minWidth: 50,
                                maxWidth: 100,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: AppColors.whiteColor,
                                border: Border.all(
                                  color:
                                  controller.selectedSize.contains(
                                    controller.size[i],
                                  )
                                      ? AppColors.themeColor
                                      : AppColors.lightBorderColorColor,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomText(
                                      controller.size[i].name ?? '-',
                                      fontSize: 12,
                                      color: AppColors.textColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  );
                }
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    );
  }

  Widget colorFilter(BuildContext context) {
    return Column(
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            iconColor: AppColors.blackColor,
            tilePadding: const EdgeInsets.only(left: 0, right: 0, bottom: 3),
            childrenPadding: const EdgeInsets.only(right: 0, left: 0),
            backgroundColor: AppColors.transparentColor,
            minTileHeight: 30,
            initiallyExpanded: true,
            title: title(title: L10Helper.of(context).colors),
            children: [
              CustomTextField(
                borderColor: AppColors.lightBorderColorColor,
                height: 38,
                onChanged: (val) {
                  List<FilterDatum> list = List.from(controller.allColor);
                  if (val.isNotEmpty) {
                    controller.color = list
                        .where(
                          (data) => data.name!.toLowerCase().startsWith(
                            val.toLowerCase(),
                          ),
                        )
                        .toSet()
                        .toList();
                  } else {
                    controller.color = List.from(list);
                  }

                  controller.update(['color']);
                },
                topPadding: 6.5,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Image.asset(
                    AppAssets.search2,
                    height: 17,
                    color: AppColors.darkTextColor,
                  ),
                ),
                controller.searchColourController,
                hintText: L10Helper.of(context).searchByColour,
                keyName: "search_color",
                fillColor: AppColors.whiteColor,
                isFilled: true,
                radius: 30,
              ),
              const SizedBox(height: 11),
              GetBuilder<FilterMenuController>(
                id: 'color',
                builder: (controller) {
                  return scrollableListWithOverscroll(
                    outerScrollController: _outerScrollController,
                    controller: _scrollControllerColors,
                    itemCount: controller.color.length,
                    context: context,
                    itemBuilder: (context, index) {
                      bool isChecked = (controller.selectedColor.contains(
                        controller.color[index],
                      ));
                      print('index......${controller.color[index].colorHex}color',);
                      return InkWell(
                        onTap: () {
                          print('tappe... ${controller.color[index].name}');
                          if (controller.color[index].name=="All") {

                            if (controller.selectedColor.length == controller.color.length) {
                              controller.selectedColor.clear();
                            } else {
                              controller.selectedColor.clear();
                              controller.selectedColor.addAll(controller.color);
                            }
                          } else {
                            print('else.....');
                            final value = controller.color[index];
                            controller.selectedColor.contains(value)
                                ? controller.selectedColor.remove(value)
                                : controller.selectedColor.add(value);
                          }
                          controller.update(['color']);
                        },

                        child: Row(
                          children: [
                            Image.asset(
                              (isChecked)
                                  ? AppAssets.checkBox
                                  : AppAssets.unCheckBox,
                              height: 15,
                              width: 15,
                            ),

                            const SizedBox(width: 10),
                            Visibility(
                              visible: controller.color[index].name!.toUpperCase()!="All",
                              child: Row(
                                children: [
                                  Container(
                                    height: 14,
                                    width: 14,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color:
                                          (controller.color[index].colorHex !=
                                                  null &&
                                              controller
                                                  .color[index]
                                                  .colorHex!
                                                  .isNotEmpty)
                                          ? hexToColor(
                                              controller.color[index].colorHex!,
                                            )
                                          : AppColors.transparentColor,
                                    ),
                                    child:
                                        (controller.color[index].colorHex ==
                                                null ||
                                            controller
                                                .color[index]
                                                .colorHex!
                                                .isEmpty)
                                        ? ClipOval(
                                            child: CustomCachedNetwork(
                                              width: 14,
                                              boxFit: BoxFit.fill,
                                              key: ValueKey(
                                                controller
                                                    .color[index]
                                                    .colorImage,
                                              ),
                                              imageUrl: controller
                                                  .color[index]
                                                  .colorImage,
                                            ),
                                          )
                                        : null,
                                  ),

                                  const SizedBox(width: 5),
                                ],
                              ),
                            ),
                            CustomText(
                              controller.color[index].name ?? '-',
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    );
  }

  Widget discountFilter(BuildContext context) {
    return Column(
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.only(left: 0, right: 0, bottom: 3),
            childrenPadding: const EdgeInsets.only(right: 0, left: 0),
            backgroundColor: AppColors.transparentColor,
            minTileHeight: 30,
            initiallyExpanded: true,
            iconColor: AppColors.blackColor,
            title: title(title: L10Helper.of(context).discount),
            children: [
              CustomTextField(
                borderColor: AppColors.lightBorderColorColor,
                onChanged: (val) {
                  List<FilterDatum> list = List.from(controller.allDiscount);
                  if (val.isNotEmpty) {
                    controller.discount = list
                        .where(
                          (data) => data.name!.toLowerCase().startsWith(
                        val.toLowerCase(),
                      ),
                    )
                        .toSet()
                        .toList();
                  } else {
                    controller.discount = List.from(list);
                  }

                  controller.update(['discount']);
                },
                height: 38,
                topPadding: 6.5,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Image.asset(
                    AppAssets.search2,
                    height: 17,
                    color: AppColors.darkTextColor,
                  ),
                ),
                controller.searchBrandController,
                hintText: L10Helper.of(context).searchByDiscount,
                keyName: "search_discount",
                fillColor: AppColors.whiteColor,
                isFilled: true,
                radius: 30,
              ),
              const SizedBox(height: 11),
              GetBuilder<FilterMenuController>(
                id: 'discount',
                builder: (controller) {
                  return scrollableListWithOverscroll(
                    outerScrollController: _outerScrollController,
                    controller: _scrollControllerDisc,
                    itemCount: controller.discount.length,
                    context: context,
                    itemBuilder: (context, index) {
                      bool isChecked= controller.selectedDiscount.contains(controller.discount[index]);
                      return InkWell(
                        onTap: () {
                          if (controller.discount[index].name=="All") {
                            if (controller.selectedDiscount.length ==
                                controller.discount.length) {
                              controller.selectedDiscount.clear();
                            } else {
                              controller.selectedDiscount.clear();
                              controller.selectedDiscount.addAll(
                                controller.discount,
                              );
                            }
                          } else {
                            final value = controller.discount[index];
                            controller.selectedDiscount.contains(value)
                                ? controller.selectedDiscount.remove(value)
                                : controller.selectedDiscount.add(value);
                          }
                          controller.update(['discount']);
                        },
                        child: Row(
                          children: [
                            Image.asset(
                              (isChecked)
                                  ? AppAssets.checkBox
                                  : AppAssets.unCheckBox,
                              height: 15,
                              width: 15,
                            ),
                            // Icon(
                            //   isChecked
                            //       ? Icons.check_box_outlined
                            //       : Icons.check_box_outline_blank_rounded,
                            //   size: 20,
                            //   color: isChecked
                            //       ? AppColors.themeColor
                            //       : AppColors.textColor,
                            // ),
                            const SizedBox(width: 10),
                            CustomText(
                              controller.discount[index].name ?? '-' ?? '-',
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    );
  }

  Widget subCategory(BuildContext context) {
    return Column(
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.only(left: 0, right: 0, bottom: 3),
            // Remove right padding
            childrenPadding: const EdgeInsets.only(right: 0, left: 0),
            // Optional
            minTileHeight: 30,

            backgroundColor: AppColors.transparentColor,
            initiallyExpanded: true,
            title: title(title: L10Helper.of(context).subCategory),
            children: [
              SizedBox(
                height: 35,
                child: ListView.separated(
                  itemCount: controller.subCategory.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return GetBuilder<FilterMenuController>(
                      id: 'selectCategory',
                      builder: (controller) {
                        return GestureDetector(
                          onTap: () {
                            print('tapped......');
                            if (controller.selectedSubCat.contains(
                              controller.subCategory[index],
                            )) {
                              controller.selectedSubCat.remove(
                                controller.subCategory[index],
                              );
                            } else {
                              controller.selectedSubCat.add(
                                controller.subCategory[index],
                              );
                            }
                            controller.update(['selectCategory']);
                          },
                          child: Container(
                            height: 35,
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              border: Border.all(
                                color:
                                    (controller.selectedSubCat.contains(
                                      controller.subCategory[index],
                                    ))
                                    ? context.theme.primaryColor
                                    : AppColors.lightBorderColorColor,
                              ),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Center(
                              child: Row(
                                children: [
                                  Center(
                                    child: CustomText(
                                      controller.subCategory[index],
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return const SizedBox(width: 8);
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget categoryFilter(BuildContext context) {
    return Column(
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            minTileHeight: 30,

            tilePadding: const EdgeInsets.only(left: 16, right: 13),
            // Remove right padding
            childrenPadding: const EdgeInsets.only(right: 15, left: 3),
            // Optional
            backgroundColor: AppColors.transparentColor,
            initiallyExpanded: true,
            iconColor: AppColors.blackColor,
            title: Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
              child: title(title: L10Helper.of(context).category),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 0),
                child: GetBuilder<FilterMenuController>(
                  id: 'selectCat',
                  builder: (controller) {
                    return Theme(
                      data: Theme.of(context).copyWith(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        dividerColor: Colors.transparent,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: ExpansionTile(
                          backgroundColor: AppColors.transparentColor,
                          iconColor: AppColors.blackColor,
                          minTileHeight: 20,
                          tilePadding: EdgeInsets.zero,
                          childrenPadding: EdgeInsets.zero,
                          title: Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: CustomText(
                              controller.selectedCat == null
                                  ? L10Helper.of(context).selectCat
                                  : capitalizeFirstLetter(
                                      controller.selectedCat?.categoryName ??
                                          '-',
                                    ),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: controller.selectedCat == null
                                  ? AppColors.textColor
                                  : AppColors.themeColor,
                            ),
                          ),
                          children: [
                            ListView(
                              shrinkWrap: true,
                              children: controller.categoryList
                                  .map((cat) => buildTile(cat))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    );
                    //   DropdownButtonHideUnderline(
                    //   child: DropdownButton2<ChildElement>(
                    //     menuItemStyleData: MenuItemStyleData(
                    //       height: 32,
                    //     ),
                    //     alignment: Alignment.centerLeft,
                    //     value: controller.selectedCat,
                    //     items: controller.categoryList
                    //         .map(
                    //           (item) => DropdownMenuItem<ChildElement>(
                    //             value: item,
                    //             alignment: Alignment.centerLeft,
                    //             // aligns item text to the left
                    //             child: Padding(
                    //               padding: EdgeInsets.zero,
                    //               // remove internal padding
                    //               child: CustomText(
                    //                 item.categoryName,
                    //                 fontSize: 12,
                    //                 fontWeight: FontWeight.w400,
                    //                 color: context
                    //                     .theme
                    //                     .textTheme
                    //                     .labelLarge!
                    //                     .color,
                    //               ),
                    //             ),
                    //           ),
                    //         )
                    //         .toList(),
                    //     onChanged: (value) {
                    //       controller.selectedCat = value!;
                    //       controller.update(['selectCat']);
                    //     },
                    //     hint: CustomText(
                    //       L10Helper.of(context).selectCat,
                    //       color: AppColors.hintColor,
                    //     ),
                    //     isExpanded: true,
                    //     style: TextStyle(
                    //       fontSize: 12,
                    //       fontWeight: FontWeight.w400,
                    //       color: context.theme.textTheme.labelLarge!.color,
                    //     ),
                    //     dropdownStyleData: DropdownStyleData(
                    //       padding: EdgeInsets.zero,
                    //       // removes padding around the dropdown menu
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(10),
                    //       ),
                    //     ),
                    //     buttonStyleData: const ButtonStyleData(
                    //       padding: EdgeInsets.symmetric(horizontal: 0),
                    //       // removes left-right button padding
                    //       height: 40,
                    //     ),
                    //     iconStyleData: const IconStyleData(
                    //       icon: Icon(Icons.keyboard_arrow_down),
                    //       iconSize: 20,
                    //     ),
                    //   ),
                    // );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildTile(ChildElement category) {
    if (category.children == null || category.children!.isEmpty) {
      return Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: InkWell(
            highlightColor: AppColors.transparentColor,
            splashColor: AppColors.transparentColor,
            focusColor: AppColors.transparentColor,
            hoverColor: AppColors.transparentColor,
            onTap: () {
              controller.selectedCat = category;
              controller.update(['selectCat']);
            },
            child: CustomText(
              capitalizeFirstLetter(category.categoryName ?? '-'),
              fontSize: 13,
              color: AppColors.blackColor,
            ),
          ),
        ),
      );
    } else {
      return ExpansionTile(
        childrenPadding: EdgeInsets.zero,
        tilePadding: EdgeInsets.zero,
        iconColor: AppColors.blackColor,
        title: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: CustomText(
            capitalizeFirstLetter(category.categoryName ?? '-'),
            fontSize: 13,
            color: AppColors.blackColor,
          ),
        ),
        children: category.children.map((child) => buildTile(child)).toList(),
      );
    }
  }
}
