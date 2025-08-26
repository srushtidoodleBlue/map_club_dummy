import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../common_controller/localization_helper.dart';
import '../../../utiles/colors.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../brand_detail/view/brand_detail_screen.dart';
import '../controller/brand_controller.dart';

class BrandScreen extends StatefulWidget {
  const BrandScreen({super.key});

  @override
  State<BrandScreen> createState() => _BrandScreenState();
}

class _BrandScreenState extends State<BrandScreen> {
  BrandController controller = Get.put(BrandController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackArrowAppBar(
        title: L10Helper.of(context).allBrands,
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Wrap(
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
                          borderRadius: BorderRadius.circular(20),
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
              )
            ],
          ),
        ),
      ),
    );
  }

}
