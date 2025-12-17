import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';

Widget customTextField({
  Widget? prefixIcon,
  FocusNode? focusNode,
  String? label,
  BorderRadius? borderRadius,
  Widget? suffixIcon,
  String? hintText,
  String? Function(String?)? validator,
  bool filled = false,
  bool readOnly = false,
  Color? fillColor,
  bool? enabled,
  TextInputAction? textInputAction,
  TextInputType? keyboardType,
  bool? isPassWordInVisible,
  TextStyle? hintStyle,
  String? initialValue,
  double? prefixSize,
  double? fontSize,
  FontWeight? fontWeight,
  TextAlign? align,
  void Function(String)? onChanged,
  void Function(String?)? onSaved,
  void Function()? onTap,
  void Function(String)? onFieldSubmitted,
  TextEditingController? controller,
}) {
  borderRadius ??= BorderRadius.circular(7);
  hintStyle ??= TextStyle(
    color: AppColors.titleTextColor,
    fontWeight: FontWeight.w500,
    fontSize: 14,
  );
  return TextFormField(
    textAlign: align ?? TextAlign.start,
    readOnly: readOnly ?? false,
    onChanged: onChanged,
    onTap: onTap,
    onSaved: onSaved,
    initialValue: initialValue,
    style: TextStyle(
      fontWeight: fontWeight ?? FontWeight.w500,
      fontSize: fontSize ?? 14,
      overflow: TextOverflow.ellipsis,
    ),
    enabled: enabled,
    onFieldSubmitted: onFieldSubmitted,
    focusNode: focusNode,
    obscureText: isPassWordInVisible ?? false,
    textInputAction: textInputAction,
    keyboardType: keyboardType,
    controller: controller,
    validator: validator,

    decoration: InputDecoration(
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 23),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.redColor, width: 2),
        borderRadius: borderRadius,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: AppColors.lightGreyColor),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: AppColors.lightGreyColor),
      ),
      labelText: label?.tr,
      labelStyle: TextStyle(color: AppColors.blackColor, fontSize: 12),
      hintText: hintText?.tr,
      hintStyle: hintStyle,
      prefixIcon: prefixIcon,
      prefixIconConstraints: BoxConstraints(maxHeight: prefixSize ?? 40),
      suffixIcon: suffixIcon,
      suffixIconConstraints: BoxConstraints(maxHeight: 24),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: AppColors.lightGreyColor),
      ),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.lightGreyColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.lightGreyColor, width: 2),
        borderRadius: borderRadius,
      ),
      filled: filled,
      fillColor: fillColor,
    ),
  );
}
