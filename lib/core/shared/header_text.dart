import 'package:flutter/material.dart';
import 'package:shrara_app/core/constants/app_colors.dart';

class HeaderText extends StatelessWidget {
  final String text;
  Color? textColor;
  double? fontSize;
  HeaderText({super.key, required this.text, this.textColor, this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? 28.0,
        fontWeight: FontWeight.w600,
        color: textColor ?? AppColors.titleTextColor,
      ),
    );
  }
}
