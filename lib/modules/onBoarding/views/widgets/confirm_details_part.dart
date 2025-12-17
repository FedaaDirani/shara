import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart' show SvgPicture;
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_string.dart';

import '../../../../core/constants/app_icons.dart' show AppIcons;

class ConfirmDetailsPart extends StatelessWidget {
  const ConfirmDetailsPart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: AppColors.whiteColor,
      ),
      child: Column(
        children: [
          customRow(
            firstText: AppString.planChoosen.tr,
            secondText: AppString.beginnerPlan.tr,
          ),
          SizedBox(height: 16),
          Divider(),
          SizedBox(height: 16),
          customRow(
            firstText: AppString.startDate.tr,
            secondText: DateFormat('d MMM,yyy ').format(DateTime.now()),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),

            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.lightBlueColor,
            ),
            child: Row(
              children: [
                SvgPicture.asset(AppIcons.warningIcon),
                SizedBox(width: 8),
                Text(
                  AppString.yourJourneyStartsAutomaticallyOnTheHomeScreen.tr,

                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.titleTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget customRow({required String firstText, required String secondText}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        firstText,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.secondaryTextColor,
        ),
      ),
      Text(
        secondText,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.secondaryTextColor,
        ),
      ),
    ],
  );
}
