import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:map_club_new/utiles/assets.dart';

class CustomLoader extends StatelessWidget {
  Color? color;

  CustomLoader({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
     // height: 100,
      constraints: const BoxConstraints(maxWidth: 200, maxHeight: 140,minHeight: 60),
      child:  Padding(
          padding: EdgeInsets.all(2),
          child: Center(
            child: Container(
              height:100,
              child: Lottie.asset(AppAssets.loader),
              // LoadingIndicator(
              //     indicatorType: Indicator.ballRotateChase,
              //
              //     /// Required, The loading type of the widget
              //     colors: [AppColors.themeColor],
              //
              //     /// Optional, The color collections
              //     strokeWidth: 2,
              //
              //     /// Optional, The stroke of the line, only applicable to widget which contains line
              //     backgroundColor: Colors.transparent,
              //
              //     /// Optional, Background of the widget
              //     pathBackgroundColor: AppColors.transparentColor
              //
              //     /// Optional, the stroke backgroundColor
              //     ),
            ),
          )
          // LoadingAnimationWidget.inkDrop(
          //
          //   size: 35,
          //   color: color ?? AppColors.themeColor,
          // ),
          ),
    );
  }
}
