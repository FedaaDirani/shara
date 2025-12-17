import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/user_profile.dart';
import 'days_widget.dart';

class DaysContainer extends StatelessWidget {
  final List<WeeklyStreak> weeklyStreak;

  const DaysContainer({super.key, required this.weeklyStreak});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: AppColors.whiteColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppString.streaks.tr,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: AppColors.titleTextColor,
            ),
          ),
          SizedBox(height: 12),
          Row(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(weeklyStreak.length, (index) {
              final day = weeklyStreak[index];
              return DaysWidget(
                day: DayProgress(day: day.day, isToday: day.played),
              );
            }),
          ),
        ],
      ),
    );
  }
}
