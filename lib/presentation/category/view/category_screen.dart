import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/home/model/category_model.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_function.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../plp/view/plp_screen.dart';
import '../controller/category_controller.dart';

class CategoryScreen extends StatefulWidget {
  CategoryData data;

  CategoryScreen({super.key, required this.data});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  CategoryController controller = Get.put(CategoryController());
  late AutoScrollController catController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.selectedCat = null;
    controller.selectedSubCat = null;
    controller.expandedIndex = null;
    controller.selectedCat = widget.data!.children.first;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.update(['categories']);
    });
    catController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.horizontal,
      suggestedRowHeight: 200,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        title: widget.data.name,
        isCart: true,
        isLike: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Container(
            height: 42,
            width: Get.width,
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Center(
              child: ListView.separated(
                shrinkWrap: true,
                separatorBuilder: (context, index) {
                  return SizedBox(width: 23);
                },
                controller: catController,
                itemCount: widget.data.children.length,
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
                          preferPosition: AutoScrollPosition.middle,
                        );
                        controller.selectedCat = widget.data.children[index];
                        controller.expandedIndex = null;
                        controller.update(['categories']);
                      },
                      child: GetBuilder<CategoryController>(
                        id: 'categories',
                        builder: (controller) {
                          return Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color:
                                      (controller.selectedCat ==
                                          widget.data!.children[index])
                                      ? AppColors.themeColor
                                      : AppColors.transparentColor,
                                ),
                              ),
                            ),
                            constraints: BoxConstraints(
                              minWidth: 50,
                              maxWidth: 200,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  textAlign: TextAlign.center,
                                  capitalizeEachWord(
                                    widget.data!.children[index].name ?? '',
                                  ),
                                  fontSize: 14,
                                  color:
                                      (controller.selectedCat ==
                                          widget.data!.children[index])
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
          ),
          Expanded(
            child: GetBuilder<CategoryController>(
              id: 'categories',
              builder: (controller) {
                return ListView.builder(
                  itemCount: controller.selectedCat!.children.length,
                  padding: const EdgeInsets.all(12),
                  itemBuilder: (context, index) {
                    final item = controller.selectedCat!.children[index];
                    final isExpanded = (controller.expandedIndex == index);
                    print(
                      'controller... expand index ${controller.expandedIndex}',
                    );
                    print('controller... expand index ${index}');
                    print('controller... expand index ${isExpanded}');

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.whiteColor,
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 2),
                              color: const Color(0xFFEEECEC),
                              spreadRadius: 1,
                              blurRadius: 1,
                            ),
                          ],
                        ),
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            dividerColor: Colors.transparent,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: ExpansionTile(
                              key: UniqueKey(),
                              //key: Key('${controller.expandedIndex == index}'),
                              backgroundColor: AppColors.transparentColor,
                              iconColor: AppColors.blackColor,
                              trailing: const Icon(
                                Icons.arrow_forward_ios_sharp,
                                size: 14,
                              ),
                              title: InkWell(
                                highlightColor: AppColors.transparentColor,
                                splashColor: AppColors.transparentColor,
                                focusColor: AppColors.transparentColor,
                                hoverColor: AppColors.transparentColor,
                                onTap: () {
                                  print('url...${item.url}');
                                  if (item.url != null) {
                                    Get.to(
                                      () => PlpScreen(
                                        categoryData: widget.data,
                                        title: controller.selectedCat!.name,
                                        url: item.url,
                                        subCategoryList: item.children,
                                        subCat:
                                            controller.selectedSubCat?.name ??
                                            '',
                                      ),
                                    );
                                  }
                                },
                                child: CustomText(
                                  item.name ?? '',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: (controller.expandedIndex == index)
                                      ? AppColors.themeColor
                                      : AppColors.blackColor,
                                ),
                              ),
                              childrenPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 0,
                              ),
                              expandedAlignment: Alignment.centerLeft,
                              initiallyExpanded: isExpanded,
                              children: [
                                GetBuilder<CategoryController>(
                                  id: "subCate",
                                  builder: (context) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (CategoryData data
                                            in item.children ?? [])
                                          buildTile(data),
                                        // Padding(
                                        //   padding: const EdgeInsets.symmetric(
                                        //     vertical: 5,
                                        //   ),
                                        //   child: (data.children.isEmpty)
                                        //       ? GestureDetector(
                                        //           onTap: () {
                                        //             print(
                                        //               'cat.....${controller.selectedCat!.name}',
                                        //             );
                                        //             print(
                                        //               'sub cat.....${controller.selectedSubCat!.name}',
                                        //             );
                                        //             print(
                                        //               'url.....${data.url}',
                                        //             );
                                        //             controller
                                        //                     .selectedSubCat1 =
                                        //                 data;
                                        //             controller.update([
                                        //               'subCate',
                                        //             ]);
                                        //             if (data.url != null) {
                                        //               Get.to(
                                        //                 () => PlpScreen(
                                        //                   categoryData:
                                        //                       widget.data,
                                        //                   title: controller
                                        //                       .selectedCat!
                                        //                       .name,
                                        //                   subCat: controller
                                        //                       .selectedSubCat!
                                        //                       .name,
                                        //                   url: data.url,
                                        //                   subCategoryList: item.children,
                                        //                 ),
                                        //               );
                                        //             }
                                        //           },
                                        //           child: CustomText(
                                        //             data.name,
                                        //             fontSize: 15,
                                        //             fontWeight:
                                        //                 FontWeight.w500,
                                        //             color:
                                        //                 (controller
                                        //                         .selectedSubCat1 ==
                                        //                     data)
                                        //                 ? AppColors.themeColor
                                        //                 : AppColors
                                        //                       .blackColor,
                                        //           ),
                                        //         )
                                        //       : ExpansionTile(
                                        //           expandedCrossAxisAlignment:
                                        //               CrossAxisAlignment
                                        //                   .start,
                                        //           backgroundColor: AppColors
                                        //               .transparentColor,
                                        //           iconColor:
                                        //               AppColors.blackColor,
                                        //           trailing: const Icon(
                                        //             Icons
                                        //                 .arrow_forward_ios_sharp,
                                        //             size: 14,
                                        //           ),
                                        //           tilePadding:
                                        //               EdgeInsets.zero,
                                        //           minTileHeight: 3,
                                        //           childrenPadding:
                                        //               EdgeInsets.zero,
                                        //           expandedAlignment:
                                        //               Alignment.centerLeft,
                                        //
                                        //           title: CustomText(
                                        //             data.name,
                                        //             fontSize: 15,
                                        //             fontWeight:
                                        //                 FontWeight.w500,
                                        //             color:
                                        //                 (controller
                                        //                         .selectedSubCat1 ==
                                        //                     data)
                                        //                 ? AppColors.themeColor
                                        //                 : AppColors
                                        //                       .blackColor,
                                        //           ),
                                        //           children: [
                                        //             Column(
                                        //               crossAxisAlignment:
                                        //                   CrossAxisAlignment
                                        //                       .start,
                                        //               children: [
                                        //                 for (
                                        //                   int subCatIndex = 0;
                                        //                   subCatIndex <
                                        //                       data
                                        //                           .children
                                        //                           .length;
                                        //                   subCatIndex++
                                        //                 ) ...[
                                        //                   GestureDetector(
                                        //                     onTap: () {
                                        //                       controller
                                        //                           .selectedSubCat2 = data
                                        //                           .children[subCatIndex];
                                        //                       controller
                                        //                           .update([
                                        //                             'subCat2',
                                        //                           ]);
                                        //                       if (data
                                        //                               .children[subCatIndex]
                                        //                               .url !=
                                        //                           null) {
                                        //                         Get.to(
                                        //                           () => PlpScreen(
                                        //                             categoryData: widget.data,
                                        //                             title: controller.selectedCat!.name,
                                        //                             url: data.children[subCatIndex].url,
                                        //                             subCategoryList: data.children,
                                        //                             subCat:data.children[subCatIndex].name,
                                        //                           ),
                                        //                         );
                                        //                       }
                                        //                     },
                                        //                     child:
                                        //                         GetBuilder<
                                        //                           CategoryController
                                        //                         >(
                                        //                           id: 'subCat2',
                                        //                           builder:
                                        //                               (
                                        //                                 controller,
                                        //                               ) {
                                        //                                 return CustomText(
                                        //                                   data.children[subCatIndex].name,
                                        //                                   fontSize:
                                        //                                       15,
                                        //                                   fontWeight:
                                        //                                       FontWeight.w500,
                                        //                                   color:
                                        //                                       (controller.selectedSubCat2 ==
                                        //                                           data)
                                        //                                       ? AppColors.themeColor
                                        //                                       : AppColors.blackColor,
                                        //                                 );
                                        //                               },
                                        //                         ),
                                        //                   ),
                                        //                 ],
                                        //               ],
                                        //             ),
                                        //           ],
                                        //         ),
                                        // ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                              onExpansionChanged: (expanded) {
                                controller.selectedSubCat =
                                    controller.selectedCat!.children[index];
                                controller.selectedSubCat2 = null;
                                controller.selectedSubCat1 = null;
                                if (controller
                                    .selectedCat!
                                    .children[index]
                                    .children
                                    .isNotEmpty) {
                                  if (expanded) {
                                    controller.expandedIndex =
                                        index; // open this
                                  } else if (controller.expandedIndex ==
                                      index) {
                                    controller.expandedIndex =
                                        null; // close this
                                  }
                                  controller.update(['categories']);
                                } else {
                                  if (item.url != null) {
                                    Get.to(
                                      () => PlpScreen(
                                        categoryData: widget.data,
                                        title: controller.selectedCat!.name,
                                        url: item.url,
                                        subCat: controller.selectedSubCat!.name,
                                        subCategoryList: item.children,
                                      ),
                                    );
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTile(CategoryData category) {
    if (category.children == null || category.children!.isEmpty) {
      return Align(
        alignment: Alignment.centerLeft,
        child: InkWell(
          highlightColor: AppColors.transparentColor,
          splashColor: AppColors.transparentColor,
          focusColor: AppColors.transparentColor,
          hoverColor: AppColors.transparentColor,
          onTap: () {
            controller.selectedSubCat = category;
            print('............ ${category.url}');
            if (category.url != null) {
              Get.to(
                () => PlpScreen(
                  categoryData: widget.data,
                  title: controller.selectedCat!.name,
                  url: category.url,
                  subCategoryList: category.children,
                  subCat: controller.selectedSubCat?.name ?? '',
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: CustomText(
              capitalizeFirstLetter(category.name ?? '-'),
              fontSize: 15,
              color: (controller.selectedSubCat == category)
                  ? AppColors.themeColor
                  : AppColors.blackColor,
            ),
          ),
        ),
      );
    } else {
      return ExpansionTile(
        childrenPadding: EdgeInsets.zero,
        tilePadding: EdgeInsets.zero,
        iconColor: AppColors.blackColor,
        minTileHeight: 10,
        title: Padding(
          padding: const EdgeInsets.only(left: 0),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 0),
            child: CustomText(
              capitalizeFirstLetter(category.name ?? '-'),
              fontSize: 15,
              color: AppColors.blackColor,
            ),
          ),
        ),
        children: category.children.map((child) => buildTile(child)).toList(),
      );
    }
  }
}
