import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_string.dart';
import '../../../core/shared/header_text.dart';
import '../../../core/shared/subtitle_text.dart';
import '../../../data/models/score_Review_response.dart';
import '../../../data/models/score_model.dart';
import '../../onBoarding/views/widgets/custom_button.dart';
import '../../questions/view/widgets/dont_give_up_part.dart';

class OffTrackScreen extends StatelessWidget {
  final ScoreResponse score;
  final ScoreReviewResponse? reviewScore;
  final bool isReview;

  OffTrackScreen({
    super.key,
    required this.score,
    this.reviewScore,
    required this.isReview,
  });

  @override
  Widget build(BuildContext context) {
    final displayScore = isReview ? reviewScore?.score ?? 0 : score.score;

    final streak = isReview
        ? reviewScore?.streakDaysCount ?? 0
        : score.streakDaysCount;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.backgroundImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              physics: BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(AppIcons.cancelIcon),
                    ),
                  ),
                  SizedBox(height: 36),
                  HeaderText(
                    text: AppString.restartYourEnergy.tr,
                    textColor: AppColors.borderBlueColor,
                  ),
                  SizedBox(height: 8),
                  SubtitleText(
                    subtitle: AppString
                        .yourScoreIsABitLowButEveryStepCountsletsGetBackOnTrackToday
                        .tr,
                  ),
                  SizedBox(height: 10.h),
                  DontGiveUpPart(
                    headText: AppString.dontGiveUp.tr,
                    subtitleText:
                        AppString.keepPracticingToGrowYourStreakAgain.tr,
                    head2Text: AppString.score.tr,
                    subtitle2Text: '$displayScore%',
                    head3Text: AppString.streaks.tr,
                    subtitle3Text: '$streak-day',
                    icon: AppIcons.fireIcon,
                  ),
                  SizedBox(height: 9.h),
                  CustomButton(
                    textButton: AppString.letsContinue.tr,
                    onTapButton: () async {
                      // ارجع للصفحة الرئيسية بعد الضغط
                      await Get.offAndToNamed(AppRoutes.mainPage);
                    },
                    buttonColor: AppColors.borderBlueColor,
                    textButtonColor: AppColors.whiteColor,
                  ),
                  SizedBox(height: 10),
                  CustomButton(
                    textButton: AppString.challengeAFriend.tr,
                    onTapButton: () {},
                    buttonColor: Colors.transparent,
                    textButtonColor: AppColors.borderBlueColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
