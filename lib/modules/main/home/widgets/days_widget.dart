import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';

class DaysWidget extends StatelessWidget {
  final DayProgress day;
  const DaysWidget({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: day.isToday
            ? AppColors.lightOrangeColor
            : AppColors.secondGreyColor,
        border: Border.all(color: AppColors.lightGreyColor),
      ),
      child: Column(
        children: [
          SvgPicture.asset(
            day.isToday ? AppIcons.fireIcon : AppIcons.greyFireIcon,
          ),
          SizedBox(height: 3),
          Text(
            day.day,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.blackColor,
            ),
          ),
        ],
      ),
    );
  }
}

class DayProgress {
  String day;
  bool isToday;
  DayProgress({required this.day, required this.isToday});
}
