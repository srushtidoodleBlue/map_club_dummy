import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:map_club_new/common_controller/localization_helper.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_text_widget.dart';

class SmoothToggleSwitch extends StatefulWidget {
  bool isBtn1Selected;
  Function? onBtn1;
  Function? onBtn2;
  double ?height;
  double ?width;
  double ?padding;

  SmoothToggleSwitch({
    this.onBtn1,
    this.onBtn2,
    this.height,
    this.padding,
    this.isBtn1Selected = true,
  });

  @override
  _SmoothToggleSwitchState createState() => _SmoothToggleSwitchState();
}

class _SmoothToggleSwitchState extends State<SmoothToggleSwitch> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height??40,
      width: widget.width??250,
      padding: EdgeInsets.symmetric(horizontal: widget.padding??6, vertical: widget.padding??5),
      decoration: BoxDecoration(
        color: Color(0xFFFFEBED),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          // Animated Background (Red pill)
          AnimatedAlign(
            duration: Duration(milliseconds: 300),
            alignment: widget.isBtn1Selected
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Container(
              width: 125, // half width
              height: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.themeColor,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),

          // Row with two tabs
          Row(
            children: [
              Expanded(
                child: InkWell(
                  splashColor: AppColors.transparentColor,
                  highlightColor: AppColors.transparentColor,
                  hoverColor: AppColors.transparentColor,
                  onTap: () {
                    setState(() {
                      widget.isBtn1Selected = true;
                    });
                    widget.onBtn1!();
                  },
                  child: Container(
                    // width: 119,
                    child: Center(
                      child: CustomText(
                        L10Helper.of(context).mobileNumber,
                        fontSize: 12,
                        color: widget.isBtn1Selected
                            ? AppColors.whiteColor
                            : AppColors.themeColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),

              // Email
              Expanded(
                child: InkWell(
                  splashColor: AppColors.transparentColor,
                  highlightColor: AppColors.transparentColor,
                  hoverColor: AppColors.transparentColor,
                  onTap: () {
                    setState(() {
                      widget.isBtn1Selected = false;
                    });
                    widget.onBtn2!();
                  },
                  child: Container(
                    // width: 119,
                    child: Center(
                      child: CustomText(
                        L10Helper.of(context).email,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: !widget.isBtn1Selected
                            ? AppColors.whiteColor
                            : AppColors.themeColor,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
