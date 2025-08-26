import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../utiles/colors.dart';
import 'custom_text_widget.dart';

class CustomDropdown extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final Map<String, dynamic>? value;
  final void Function(Map<String, dynamic>?) onChanged;
  final String hint;
  final String? labelText;
  final bool isRequired;
  final double? margin;
  final bool? onlyRight;
  final bool? leftOnly;
  final double? labelFontSize;
  final Color? labelColor;
  final double radius;
  final Color? borderColor;
  final Color? fillColor;
  final double? height;
  final bool? isLabel;

  // ✅ Validator support
  final String? Function(Map<String, dynamic>?)? validator;

  const CustomDropdown({
    Key? key,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.hint,
    this.labelText,
    this.isRequired = false,
    this.margin,
    this.onlyRight = false,
    this.leftOnly = false,
    this.labelFontSize,
    this.labelColor,
    this.radius = 5,
    this.borderColor,
    this.fillColor,
    this.height,
    this.isLabel,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: margin ?? 0),
      child: FormField<Map<String, dynamic>>(
        validator: validator,
        initialValue: value,
        builder: (FormFieldState<Map<String, dynamic>> state) {
          final effectiveBorderColor = state.hasError
              ? AppColors.errorColor
              : borderColor ?? AppColors.borderColor;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isLabel ?? false)
                Padding(
                  padding: EdgeInsets.only(
                    left: onlyRight!
                        ? 5
                        : (margin == null)
                        ? 5
                        : (margin! + 5),
                    bottom: 4,
                  ),
                  child: CustomText(
                    labelText ?? hint+"${isRequired ? "*" : ""}",
                    fontSize: labelFontSize ?? 11.sp,
                    fontWeight: FontWeight.w400,
                    color: labelColor ?? AppColors.blackColor,
                  ),
                ),
              Container(
                height: height ?? 48,
                decoration: BoxDecoration(
                  color: fillColor ?? AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(radius),
                  border: Border.all(color: effectiveBorderColor),
                ),
                padding: const EdgeInsets.only(right: 8),
                child: Center(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton2<Map<String, dynamic>>(

                      value: state.value,
                      isExpanded: true,
                      hint: CustomText(
                        "$hint${isRequired ? "*" : ""}",
                        fontWeight: FontWeight.w400,
                        fontSize: 11.sp,
                        color: AppColors.textColor,
                      ),
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 11.sp,
                        color: AppColors.textColor,
                      ),
                      items: items.map((item) {
                        return DropdownMenuItem<Map<String, dynamic>>(
                          value: item,


                          child: CustomText(
                            item['name']?.toString() ?? '',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        onChanged(val);
                        state.didChange(val); // inform FormField
                      },
                      menuItemStyleData: MenuItemStyleData(
                        height: 33, // ✅ control vertical spacing (reduce from default ~48)
                        padding: EdgeInsets.symmetric(horizontal: 12), // Optional
                      ),
                      iconStyleData: IconStyleData(
                        icon: const Icon(Icons.keyboard_arrow_down_rounded),
                        iconSize: 22,
                        iconEnabledColor: AppColors.textColor,
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        offset: const Offset(0, -10),

                      ),
                      buttonStyleData: const ButtonStyleData(
                        padding: EdgeInsets.zero,
                        decoration: BoxDecoration(),
                      ),
                    ),
                  ),
                ),
              ),
              if (state.hasError)
                Padding(
                  padding: const EdgeInsets.only(left: 4, top: 4),
                  child: CustomText(
                    state.errorText ?? '',
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: AppColors.errorColor,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class CustomDropdownDynamic<T> extends StatelessWidget {
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final void Function(T?) onChanged;
  final String hint;
  final String? labelText;
  final bool isRequired;
  final double? margin;
  final bool? onlyRight;
  final bool? leftOnly;
  final double? labelFontSize;
  final Color? labelColor;
  final double radius;
  final Color? borderColor;
  final Color? fillColor;
  final double? height;
  final bool? isLabel;

  // ✅ Validator support
  final String? Function(T?)? validator;

  const CustomDropdownDynamic({
    Key? key,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.hint,
    this.labelText,
    this.isRequired = false,
    this.margin,
    this.onlyRight = false,
    this.leftOnly = false,
    this.labelFontSize,
    this.labelColor,
    this.radius = 5,
    this.borderColor,
    this.fillColor,
    this.height,
    this.isLabel,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: margin ?? 0),
      child: FormField<T>(
        validator: validator,
        initialValue: value,
        builder: (FormFieldState<T> state) {
          final effectiveBorderColor = state.hasError
              ? AppColors.errorColor
              : borderColor ?? AppColors.borderColor;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isLabel ?? false)
                Padding(
                  padding: EdgeInsets.only(
                    left: onlyRight!
                        ? 5
                        : (margin == null)
                        ? 5
                        : (margin! + 5),
                    bottom: 4,
                  ),
                  child: CustomText(
                    (labelText ?? hint)+"${isRequired ? "*" : ""}",
                    fontSize: labelFontSize ?? 11.sp,
                    fontWeight: FontWeight.w400,
                    color: labelColor ?? AppColors.blackColor,
                  ),
                ),
              Container(
                height: height ?? 48,
                decoration: BoxDecoration(
                  color: fillColor ?? AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(radius),
                  border: Border.all(color: effectiveBorderColor),
                ),
                padding: const EdgeInsets.only(right: 8),
                child: Center(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton2<T>(
                      value: state.value,
                      isExpanded: true,
                      hint: CustomText(
                        "$hint",
                        fontWeight: FontWeight.w400,
                        fontSize: 11.sp,
                        color: AppColors.textColor,
                      ),
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 11.sp,
                        color: AppColors.textColor,
                      ),
                      items: items,
                      onChanged: (val) {
                        onChanged(val);
                        state.didChange(val); // inform FormField
                      },
                      menuItemStyleData: const MenuItemStyleData(
                        height: 33,
                        padding: EdgeInsets.symmetric(horizontal: 12),
                      ),
                      iconStyleData: IconStyleData(
                        icon: const Icon(Icons.keyboard_arrow_down_rounded),
                        iconSize: 22,
                        iconEnabledColor: AppColors.textColor,
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        offset: const Offset(0, -10),
                      ),
                      buttonStyleData: const ButtonStyleData(
                        padding: EdgeInsets.zero,
                        decoration: BoxDecoration(),
                      ),
                    ),
                  ),
                ),
              ),
              if (state.hasError)
                Padding(
                  padding: const EdgeInsets.only(left: 4, top: 4),
                  child: CustomText(
                    state.errorText ?? '',
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: AppColors.errorColor,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
