import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/data/models/user_lessons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';

class LevelNumSection extends StatelessWidget {
  final UserLesson lesson;
  final int earnedPoints;
  LevelNumSection({
    super.key,
    required this.lesson,
    required this.earnedPoints,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return Container(
      width: double.infinity,

      padding: EdgeInsetsGeometry.symmetric(vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.lightPurbleColor, AppColors.purbleColor],
        ),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 80,
                height: 80,
                child: CircularProgressIndicator(
                  value: 0.2,
                  strokeWidth: 8,
                  backgroundColor: AppColors.purble2Color,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.orangeColor,
                  ),
                ),
              ),
              Text(
                lesson.lessonId.toString(),
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w600,
                  color: AppColors.whiteColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            AppString.level.tr,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.whiteColor,
            ),
          ),
          SizedBox(height: 5),
          Text(
            AppString
                .takeTheFirstStepStartSmallConversationsAndOpenNewConnections
                .tr,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.whiteColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Container(
            width: 132,
            height: 38,
            padding: EdgeInsetsGeometry.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: AppColors.pinkColor,
            ),
            child: Row(
              textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
              children: [
                SvgPicture.asset(AppIcons.pointsIcon),
                SizedBox(width: 5),
                Text(
                  '+$earnedPoints ${AppString.pts.tr}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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
