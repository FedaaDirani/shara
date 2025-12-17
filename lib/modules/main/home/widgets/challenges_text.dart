import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/core/constants/app_string.dart';

import '../../../../core/constants/app_colors.dart';

class ChallengesText extends StatelessWidget {
  const ChallengesText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppString.challenges.tr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.titleTextColor,
          ),
        ),
        InkWell(
          onTap: () {
            Get.toNamed(AppRoutes.comingSoonPage);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(200),
              color: AppColors.lightBlueColor,
            ),
            child: Text(
              AppString.seeAll.tr,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.enabledButtonColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
