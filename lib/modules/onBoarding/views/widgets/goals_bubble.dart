import 'package:flutter/material.dart';
import 'package:shrara_app/core/constants/app_colors.dart';

class GoalBubble extends StatelessWidget {
  final String text;
  final bool isSelected;
  final double size;

  const GoalBubble({
    super.key,
    required this.text,
    required this.isSelected,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = const LinearGradient(
      colors: [
        Color(0xFF4A90E2),
        Color(0xFFA87FF3),
        Color(0xFFF5A623),
        Color(0xFFF76C6C),
      ],
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(3),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: isSelected ? null : gradient,
        // color: isSelected ? AppColors.lightBlueColor : AppColors.whiteColor,
        border: isSelected
            ? Border.all(color: AppColors.borderBlueColor, width: 3)
            : Border.all(color: AppColors.lightGreyColor, width: 2),
      ),
      child: Container(
        width: size / 2,
        height: size / 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? AppColors.lightBlueColor : AppColors.whiteColor,
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? AppColors.borderBlueColor : Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
