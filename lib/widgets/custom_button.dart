import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_club_new/utiles/colors.dart';
import 'package:map_club_new/widgets/custom_loader.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final VoidCallback onPressed;
  final Color color;
  final bool isBorder;
  final double? fontSize;
  final double? width;
  final double? height;
  final double? radius;
  final double? borderWidth;
  final Color? borderColor;
  final FontWeight? fontWeight;
  final Color textColor;
  final String? keyName; // 🔑 Key name for testing

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.color = AppColors.themeColor, // Default red color
    this.textColor = Colors.white,
    this.keyName,
    this.width,
    this.height,
    this.fontSize,
    this.borderWidth,
    this.radius,
    this.borderColor,
    this.isBorder = false,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      key: keyName != null ? Key(keyName!) : null, // 🔑 Assign key if provided
      color: color,
      borderRadius: BorderRadius.circular(radius ?? 30),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(radius ?? 30),
        splashColor: Colors.white24,
        child: Container(
          height: height ?? 40,
          width: width ?? Get.width,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius ?? 30),
            border: Border.all(
              color: (isBorder)
                  ? borderColor ?? context.theme.primaryColor
                  : color,
              width: borderWidth ?? 1,
            ),
          ),
          alignment: Alignment.center,
          child: Center(
            child: (isLoading)
                ? CustomLoader()
                : Text(
                    text,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: fontWeight ?? FontWeight.w400,
                      fontSize: fontSize ?? 15,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
