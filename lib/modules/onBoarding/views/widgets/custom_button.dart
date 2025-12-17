import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';

class CustomButton extends StatelessWidget {
  final void Function() onTapButton;
  final Color buttonColor;
  final Color textButtonColor;
  String? textButton;
  Widget? loading;

  CustomButton({
    super.key,
    required this.onTapButton,
    required this.buttonColor,
    required this.textButtonColor,
    this.textButton,
    this.loading,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loading != null ? null : onTapButton,
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: buttonColor,
        ),
        child:
            loading ??
            Text(
              textButton ?? AppString.continuee.tr,
              style: TextStyle(
                color: textButtonColor,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
      ),
    );
  }
}
