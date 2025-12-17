import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/shared/header_text.dart';
import '../../../../core/shared/subtitle_text.dart';

class HeadSection extends StatelessWidget {
  const HeadSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 60.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderText(text: AppString.myLevels.tr),
              SizedBox(height: 5),
              SubtitleText(
                subtitle:
                    AppString.trackYourProgressUnlockNewStepsOnYourJourney.tr,
              ),
            ],
          ),
        ),

        Image.asset(AppImages.myLevelsImage, width: 20.w),
      ],
    );
  }
}
