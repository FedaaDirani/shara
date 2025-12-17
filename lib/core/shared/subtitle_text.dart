import 'package:flutter/material.dart';
import 'package:shrara_app/core/constants/app_colors.dart';

class SubtitleText extends StatelessWidget {
  final String subtitle;
  TextAlign? textAlign;
  double? fontSize;

  SubtitleText({
    super.key,
    required this.subtitle,
    this.textAlign,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      subtitle,
      textAlign: textAlign ?? TextAlign.start,
      style: TextStyle(
        fontSize: fontSize ?? 18,
        fontWeight: FontWeight.w400,
        color: AppColors.titleTextColor,
      ),
    );
  }
}
