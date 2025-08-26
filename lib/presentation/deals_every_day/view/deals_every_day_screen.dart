import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/assets.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_text_widget.dart';
import '../controller/deals_every_day_controller.dart';
import 'deals_every_day_detail.dart';

class DealsEveryDayScreen extends StatefulWidget {
  const DealsEveryDayScreen({super.key});

  @override
  State<DealsEveryDayScreen> createState() => _DealsEveryDayScreenState();
}

class _DealsEveryDayScreenState extends State<DealsEveryDayScreen> {
  DealsEveryDayController controller = Get.put(DealsEveryDayController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        title: L10Helper.of(context).dealsEveryDay,
        action: [
          Padding(
            padding: const EdgeInsets.only(right: 13),
            child: Image.asset(
              AppAssets.like,
              height: 22,
            ),
          )
        ],
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            SizedBox(
              height: 38,
              child: ListView.builder(
                itemCount: controller.dealsFilterList.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return GetBuilder<DealsEveryDayController>(
                    id: 'dealEveryBrand',
                    builder: (controller) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: GestureDetector(
                          onTap: () {
                            print('tapped......');
                            controller.selectedCat =
                                controller.dealsFilterList[index];
                            controller.update(['dealEveryBrand']);
                          },
                          child: Container(
                            height: 38,
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              border: Border.all(
                                  color: (controller.selectedCat ==
                                          controller.dealsFilterList[index])
                                      ? context.theme.primaryColor
                                      : AppColors.lightBorderColorColor),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Center(
                              child: Row(
                                children: [
                                  Center(
                                    child: CustomText(
                                      controller.dealsFilterList[index],
                                      fontWeight: FontWeight.w500,
                                      fontSize:
                                          (controller.dealsFilterList[index] ==
                                                  controller.selectedCat)
                                              ? 12
                                              : 12,
                                    ),
                                  ),
                                ],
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
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: GridView.builder(
                  itemCount: 10,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      mainAxisExtent: 147,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 10,
                      crossAxisCount: 2),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Get.to(() => const DealsEveryDayDetailScreen());
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            boxShadow: [
                              BoxShadow(
                                  color: AppColors.shadowColor,
                                  offset: Offset(0, 4),
                                  blurRadius: 2)
                            ],
                            borderRadius: BorderRadius.circular(5)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(5),
                                  topLeft: Radius.circular(5)),
                              child: Image.asset(
                                  "assets/static/img_every_day_deals.png",
                                  height: 80,
                                  width: Get.width,
                                  fit: BoxFit.fill),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    "[SOGO] Gabung MAPCLUB sekarang dan dapatkan Voucher diskon  ",
                                    maxLines: 3,
                                    fontSize: (2.6).w,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  CustomText(
                                    "Rp50.00",
                                    maxLines: 3,
                                    fontSize: (2.6).w,
                                    fontWeight: FontWeight.w500,
                                    color: context.theme.primaryColor,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
