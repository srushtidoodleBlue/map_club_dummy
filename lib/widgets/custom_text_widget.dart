import 'package:flutter/material.dart';
import '../const/app_constant.dart';
import '../utiles/colors.dart';

class CustomText extends StatelessWidget {
  String? text;
  FontWeight? fontWeight;
  TextAlign? textAlign;
  int? maxLines;
  double? fontSize;
  Color? color;
  String? fontFamily;
  FontStyle? fontStyle;
  TextDecoration? textDecoration;
  final List<Shadow>? shadows;
  double? height;
  final Color? decorationColor;

  CustomText(
    this.text, {
    super.key,
    this.fontSize,
    this.color,
    this.textAlign,
    this.fontWeight,
    this.maxLines,
    this.fontFamily,
    this.fontStyle,
    this.shadows,
    this.textDecoration,
        this.height,
    this.decorationColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text!,

      style: TextStyle(
        color: color ?? AppColors.blackColor,
        fontSize: fontSize ?? 13,

        height: height,
        overflow: TextOverflow.ellipsis,
        fontStyle: fontStyle ?? FontStyle.normal,
        shadows:
            shadows ??
            [
              // 🔥 Default Shadow
            ],
        decorationColor: decorationColor ?? color,

        decoration: textDecoration,
        fontFamily: fontFamily ?? AppConstant.dmSans,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }
}
