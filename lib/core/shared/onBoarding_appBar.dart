import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_icons.dart';

AppBar onBoardingAppBar({
  double? width,
  IconData? icon,
  Widget? title,
  Widget? leading,
  String? text,
  bool centerTitle = true,
  bool? isArabic,
  Alignment? align,
  double? fontSize,
  void Function()? onPressed,
}) {
  return AppBar(
    forceMaterialTransparency: true,
    title:
        title ??
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 6,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.lightGreyColor,
              ),
            ),
            Container(
              width: width,
              height: 6,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFF5A623),
                    Color(0xFFF76C6C),
                    Color(0xFFA87FF3),
                    Color(0xFF4A90E2),
                  ],
                ),
              ),
            ),
          ],
        ),
    centerTitle: centerTitle,
    leading:
        leading ??
        IconButton(
          icon: (isArabic ?? false)
              ? Transform.flip(
                  flipX: true,
                  child: SvgPicture.asset(AppIcons.backArrowIcon),
                )
              : SvgPicture.asset(AppIcons.backArrowIcon),
          onPressed:
              onPressed ??
              () {
                Get.back();
              },
        ),
    actions: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Text(
          text ?? '',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.greyTextColor,
          ),
        ),
      ),
    ],
    backgroundColor: Colors.transparent,
    elevation: 0,
  );
}
