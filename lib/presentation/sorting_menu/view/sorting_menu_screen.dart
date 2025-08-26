import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/presentation/sorting_menu/controller/sorting_menu_controller.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_text_widget.dart';

class SortingMenuOption extends StatefulWidget {
  Map? selectedSorting;
  Function(Map)? onSelected;
  Widget? child;

  Offset? offset;

  SortingMenuOption({
    super.key,
    this.selectedSorting,
    this.onSelected,
    this.child,
    this.offset,
  });

  @override
  State<SortingMenuOption> createState() => _SortingMenuOptionState();
}

class _SortingMenuOptionState extends State<SortingMenuOption> {
  SortingMenuController controller = Get.put(SortingMenuController());

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: 1200, minWidth: 30),
      child: GetBuilder<SortingMenuController>(
        id: 'setSort',
        builder: (controller) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PopupMenuButton<Map>(
                itemBuilder: (context) => [
                  for (int i = 0; i < controller.sortingMenu.length; i++)
                    PopupMenuItem<Map>(
                      padding: const EdgeInsets.only(left: 20),
                      height: 30,
                      value: controller.sortingMenu[i],
                      child: SizedBox(
                        width: 170,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            (widget.selectedSorting ==
                                    controller.sortingMenu[i])
                                ? Center(
                                    child: Container(
                                      height: 17,
                                      width: 2.5,
                                      color: AppColors.themeColor,
                                    ),
                                  )
                                : Container(),
                            SizedBox(width: 12),
                            Image.asset(
                              controller.sortingMenu[i]['img'],
                              height: 18,
                              width: 18,
                              color:
                                  ((widget.selectedSorting ==
                                      controller.sortingMenu[i]))
                                  ? AppColors.themeColor
                                  : AppColors.blackColor,
                            ),
                            const SizedBox(width: 6),
                            CustomText(
                              controller.sortingMenu[i]['name'],
                              fontSize: 15,
                              fontWeight:
                              ((widget.selectedSorting ==
                                  controller.sortingMenu[i]))
                                  ? FontWeight.w500
                                  : FontWeight.w300,

                              color:
                              ((widget.selectedSorting ==
                                  controller.sortingMenu[i]))
                                  ? AppColors.themeColor
                                  : AppColors.blackColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
                offset: widget.offset ?? Offset(10, 30),
                color: AppColors.whiteColor,
                elevation: 2,

                onSelected: (value) {
                  print(value);
                  controller.selectedSorting = value;
                  widget.onSelected!(value);
                  controller.update(['setSort']);
                },

                child:
                    widget.child ??
                    Container(
                      child: Row(
                        children: [
                          CustomText(
                            widget.selectedSorting?['name']! ??
                                L10Helper.of(
                                  context,
                                ).sortBy.replaceAll(":", ""),
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Color(0xFF434343),
                          ),
                          SizedBox(width: 5),
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Image.asset(AppAssets.arrowDown, height: 6),
                          ),
                        ],
                      ),
                    ),
              ),
            ],
          );
        },
      ),
    );
  }
}
