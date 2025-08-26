import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/presentation/map_club_multiverse/controller/map_club_multiverse_controller.dart';
import 'package:map_club_new/utiles/assets.dart';
import 'package:map_club_new/widgets/custom_app_bar.dart';
import 'package:sizer/sizer.dart';

import '../../../utiles/colors.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../brand_detail/view/brand_detail_screen.dart';

class MapClubMultiVerseScreen extends StatefulWidget {
  const MapClubMultiVerseScreen({super.key});

  @override
  State<MapClubMultiVerseScreen> createState() =>
      _MapClubMultiVerseScreenState();
}

class _MapClubMultiVerseScreenState extends State<MapClubMultiVerseScreen> {
  MapClubMultiverseController controller = Get.put(
    MapClubMultiverseController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(title: L10Helper.of(context).mapclubMultiverse),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: ListView.separated(
                  itemCount: controller.universeList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return GetBuilder<MapClubMultiverseController>(
                      id: 'selectBrand',
                      builder: (controller) {
                        return GestureDetector(
                          onTap: () {
                            print('tapped......');
                            controller.selectedUniverse =
                                controller.universeList[index];
                            controller.update(['selectBrand']);
                          },
                          child: Container(
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              border: Border.all(
                                color:
                                    (controller.selectedUniverse ==
                                        controller.universeList[index])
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
                                      controller.universeList[index],
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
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
                    return SizedBox(width: 8);
                  },
                ),
              ),
              SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: CustomText(
                  L10Helper.of(context).coupons,
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 18),
              Container(
                height: 105,
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 12);
                  },
                  scrollDirection: Axis.horizontal,
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    return Container(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          "assets/static/img_coupons_list.png",
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: CustomText(
                  L10Helper.of(context).brands,
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 18),
              Expanded(
                child:  SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        for (int i = 0; i < controller.brandList.length; i++) ...[
                          GestureDetector(
                            onTap: () {
                              Get.to(
                                    () => BrandDetailScreen(
                                  brandName: controller.brandList[i]['name'],
                                  img: controller.brandList[i]['img'],
                                ),
                              );
                            },
                            child: Container(
                              width: (Get.width - 50) / 3,
                              height: (Get.width - 50) / 3,
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                    color: AppColors.lightBorderColorColor),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all((5).w),
                                child: Image.asset(controller.brandList[i]['img']),
                              ),
                            ),
                          )
                        ]
                      ],
                    ),
                  ),
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
