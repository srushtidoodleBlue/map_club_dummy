import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../utiles/colors.dart';
import 'custom_text_widget.dart';

// class CustomTextField extends StatelessWidget {
//   final TextEditingController? controller;
//   final String? hintText;
//   final String? keyName;
//   final String? labelText;
//   final Widget? suffixIcon;
//   final bool? isObSecure;
//   final bool? isRequired;
//   final bool? digitsOnly;
//   final int? maxLength;
//   final Color? fillColor;
//   final Color? borderColor;
//   final double? radius;
//   final TextInputType? keyboardType;
//   final Function? onTap;
//   final String? Function(String?)? validator;
//   final ValueChanged<String>? onChanged;
//   final ValueChanged<String>? onSubmitted;
//   final bool? isLabel;
//   final bool? readOnly;
//   final Widget? prefixIcon;
//   final Color? labelColor;
//   final Color? errorColor;
//   final AutovalidateMode? autoValidateMode;
//   final int? maxLine;
//   final double? margin;
//   final bool? onlyRight;
//   final bool? leftOnly;
//   final String? infoText;
//   final double? labelFontSize;
//   final bool? isFilled;
//
//   const CustomTextField(
//       this.controller, {
//         super.key,
//         this.hintText,
//         this.labelFontSize,
//         this.infoText,
//         this.keyName,
//         this.labelText,
//         this.suffixIcon,
//         this.borderColor,
//         this.errorColor,
//         this.radius,
//         this.isObSecure,
//         this.margin,
//         this.validator,
//         this.onlyRight = false,
//         this.leftOnly = false,
//         this.keyboardType,
//         this.isRequired,
//         this.maxLength,
//         this.fillColor,
//         this.autoValidateMode,
//         this.prefixIcon,
//         this.readOnly = false,
//         this.onChanged,
//         this.onTap,
//         this.isLabel = false,
//         this.onSubmitted,
//         this.labelColor,
//         this.digitsOnly = false,
//         this.maxLine,
//         this.isFilled=false
//
//       });
//
//   @override
//   Widget build(BuildContext context) {
//     return FormField<String>(
//       autovalidateMode: autoValidateMode ?? AutovalidateMode.onUnfocus,
//       validator: validator,
//       builder: (FormFieldState<String> field) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (isLabel ?? false)
//               Padding(
//                 padding: EdgeInsets.only(
//                     left: onlyRight!
//                         ? 5
//                         : (margin == null)
//                         ? 5
//                         : (margin! + 5),
//                     bottom: 7),
//                 child: CustomText(
//                   labelText ?? hintText ?? '',
//                   fontSize: labelFontSize ?? 11.sp,
//                   fontWeight: FontWeight.w400,
//                   color: labelColor ?? AppColors.blackColor,
//                 ),
//               ),
//             Padding(
//               padding: (leftOnly!)
//                   ? EdgeInsets.only(left: margin ?? 0,top: 5,)
//                   : (onlyRight!)
//                   ? EdgeInsets.only(right: margin ?? 0)
//                   : EdgeInsets.symmetric(horizontal: margin ?? 0),
//               child: Container(
//                  height: 47,
//                 decoration: BoxDecoration(
//                   color: fillColor ?? AppColors.whiteColor,
//                   borderRadius: BorderRadius.circular(radius ?? 5),
//                   // boxShadow: isShadow!
//                   //     ? [
//                   //         BoxShadow(
//                   //             offset: const Offset(0, 2),
//                   //             blurRadius: 4,
//                   //             color: AppColors.shadowColor)
//                   //       ]
//                   //     : [],
//                   border: Border.all(
//                     color: field.hasError
//                         ? errorColor ?? AppColors.errorColor
//                         : (borderColor != null)
//                         ? borderColor!
//                         : fillColor ?? AppColors.whiteColor,
//                   ),
//                 ),
//                 child: Center(
//                   child: TextField(
//                     controller: controller,
//                     key: Key(keyName!),
//                     obscureText: isObSecure ?? false,
//                     keyboardType: keyboardType ?? TextInputType.text,
//                     inputFormatters: digitsOnly!
//                         ? [FilteringTextInputFormatter.allow(RegExp('[0-9,]'))]
//                         : [],
//                     maxLength: maxLength,
//                     onTap: () {
//                       if (onTap != null) onTap!();
//                     },
//                     onChanged: (value) {
//                       field.didChange(value);
//                       if (onChanged != null) onChanged!(value);
//                     },
//                     onSubmitted: onSubmitted,
//                     readOnly: readOnly ?? false,
//                     maxLines: maxLine ?? 1,
//                     cursorColor: AppColors.textColor,
//                     style: TextStyle(
//                       fontWeight: FontWeight.w400,
//                       fontSize: 11.sp,
//                       color: AppColors.textColor,
//                     ),
//                     decoration: InputDecoration(
//                       isDense: true,
//
//                       border: OutlineInputBorder(
//                         borderSide: BorderSide(
//                             color: field.hasError
//                                 ? AppColors.transparentColor
//                                 : AppColors.borderColor),
//                         borderRadius: BorderRadius.circular(5),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(
//                             color: field.hasError
//                                 ? AppColors.transparentColor
//                                 : AppColors.borderColor),
//                         borderRadius: BorderRadius.circular(5),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(
//                             color: field.hasError
//                                 ? AppColors.transparentColor
//                                 : AppColors.borderColor),
//                         borderRadius: BorderRadius.circular(5),
//                       ),
//                       counterText: '',
//                       contentPadding: EdgeInsets.only(
//                         left: 15,
//                         top: (maxLine != null) ? 40 : 25,
//                         right: 10,
//                         bottom: 12,
//                       ),
//                       prefixIcon: prefixIcon,
//                       suffixIcon: suffixIcon,
//                       suffixIconConstraints: const BoxConstraints(
//                           minWidth: 0,
//                           maxWidth: 75,
//                           minHeight: 20,
//                           maxHeight: 40),
//                       hintText: "$hintText${(isRequired ?? false) ? "*" : ""}",
//                       hintStyle:  TextStyle(
//                         fontWeight: FontWeight.w400,
//                         fontSize: 11.sp,
//                         color: AppColors.textColor,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             if (field.hasError) ...[
//               Padding(
//                 padding: EdgeInsets.only(top: 3, left: (margin ?? 0) + 3),
//                 child: CustomText(
//                   field.errorText!,
//                   fontSize: 11,
//                   fontWeight: FontWeight.w400,
//                   color: errorColor ?? AppColors.errorColor,
//                 ),
//               ),
//             ] else ...[
//               if (infoText != null)
//                 Padding(
//                   padding: const EdgeInsets.only(left: 5),
//                   child: CustomText(
//                     infoText,
//                     fontSize: 11,
//                     fontWeight: FontWeight.w400,
//                     color: AppColors.textColor,
//                   ),
//                 ),
//             ]
//           ],
//         );
//       },
//     );
//   }
// }
class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? keyName;
  final String? labelText;
  final Widget? suffixIcon;
  final bool? isObSecure;
  final bool? isRequired;
  final bool? digitsOnly;
  final int? maxLength;
  final Color? fillColor;
  final Color? borderColor;
  final double? radius;
  final TextInputType? keyboardType;
  final Function? onTap;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool? isLabel;
  final bool? readOnly;
  final Widget? prefixIcon;
  final Color? labelColor;
  final Color? errorColor;
  final AutovalidateMode? autoValidateMode;
  final int? maxLine;
  final double? margin;
  final bool? onlyRight;
  final double? height;
  final bool? leftOnly;
  final double? topPadding;
  final String? infoText;
  final double? labelFontSize;
  final bool? isFilled;
  final bool? isNameOnly;

  const CustomTextField(
    this.controller, {
    super.key,
    this.hintText,
    this.labelFontSize,
    this.infoText,
    this.keyName,
    this.labelText,
    this.topPadding,
    this.height,
    this.suffixIcon,
    this.borderColor,
    this.errorColor,
    this.radius,
    this.isObSecure,
    this.margin,
    this.validator,
    this.onlyRight = false,
    this.leftOnly = false,
    this.keyboardType,
    this.isRequired,
    this.maxLength,
    this.fillColor,
    this.autoValidateMode,
    this.prefixIcon,
    this.readOnly = false,
    this.onChanged,
    this.onTap,
    this.isLabel = false,
    this.onSubmitted,
    this.labelColor,
    this.digitsOnly = false,
    this.maxLine,
    this.isFilled = false,
    this.isNameOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      autovalidateMode: autoValidateMode ?? AutovalidateMode.onUnfocus,
      validator: validator,
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isLabel ?? false)
              Padding(
                padding: EdgeInsets.only(
                  left: onlyRight!
                      ? 3
                      : (margin == null)
                      ? 3
                      : (margin! + 3),
                  bottom: 7,
                ),
                child: CustomText(
                  labelText ?? hintText ?? ''+((isRequired ?? false) ? "*" : ""),
                  fontSize: labelFontSize ?? 11.sp,
                  fontWeight: FontWeight.w400,
                  color: labelColor ?? AppColors.blackColor,
                ),
              ),
            Padding(
              padding: (leftOnly!)
                  ? EdgeInsets.only(left: margin ?? 0, top: 5)
                  : (onlyRight!)
                  ? EdgeInsets.only(right: margin ?? 0)
                  : EdgeInsets.symmetric(horizontal: margin ?? 0),
              child: Container(
                height: height ?? 47,
                decoration: BoxDecoration(
                  color: fillColor ?? AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(radius ?? 5),
                  border: Border.all(
                    color: field.hasError
                        ? errorColor ?? AppColors.errorColor
                        : borderColor ?? AppColors.borderColor,
                    width: field.hasError ? 1 : 1.0,
                  ),
                ),
                child: Center(
                  child: TextField(

                    onEditingComplete: () {
                      print('complete...');
                    },
                    controller: controller,
                    key: Key(keyName ?? ''),
                    obscureText: isObSecure ?? false,
                    keyboardType: keyboardType ?? TextInputType.text,
                    inputFormatters: isNameOnly!
                        ? [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z\s]'),
                            ),
                          ]
                        : digitsOnly!
                        ? [FilteringTextInputFormatter.allow(RegExp('[0-9,]'))]
                        : [],
                    maxLength: maxLength,
                    onTap: () => onTap?.call(),
                    onChanged: (value) {
                      field.didChange(value);
                      onChanged?.call(value);
                    },
                    onSubmitted: onSubmitted,
                    readOnly: readOnly ?? false,
                    maxLines: maxLine ?? 1,
                    cursorColor: AppColors.textColor,
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 11.sp,
                      color: AppColors.textColor,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      counterText: '',
                      contentPadding: EdgeInsets.only(
                        left: 15,
                        top: (maxLine != null) ? topPadding??40 : 25,
                        right: 10,
                        bottom: topPadding??12,
                      ),
                      prefixIcon: prefixIcon,
                      prefixIconConstraints: BoxConstraints(minWidth: 20,maxWidth: 150),
                      suffixIcon: suffixIcon,
                      suffixIconConstraints: const BoxConstraints(
                        minWidth: 0,
                        maxWidth: 75,
                        minHeight: 20,
                        maxHeight: 40,
                      ),
                      hintText: "$hintText",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 11.sp,
                        color: AppColors.textColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (field.hasError)
              Padding(
                padding: EdgeInsets.only(top: 3, left: (margin ?? 0) + 3),
                child: CustomText(
                  field.errorText!,
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: errorColor ?? AppColors.errorColor,
                ),
              )
            else if (infoText != null)
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: CustomText(
                  infoText!,
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textColor,
                ),
              ),
          ],
        );
      },
    );
  }
}
