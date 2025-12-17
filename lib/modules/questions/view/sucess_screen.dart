import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/data/models/score_Review_response.dart';
import 'package:shrara_app/data/models/score_model.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';
import 'package:sizer/sizer.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_string.dart';
import '../../../core/shared/header_text.dart';
import '../../../core/shared/subtitle_text.dart';
import '../../main/bloc/main_event.dart';
import '../../onBoarding/views/widgets/congrats_part.dart';
import '../../onBoarding/views/widgets/custom_button.dart';

class QuestionSucessScreen extends StatelessWidget {
  String getDayText(int days) {
    if (days == 1) {
      return 'يوم';
    } else if (days >= 3 && days <= 10) {
      return 'أيام';
    } else {
      return 'يوم';
    }
  }

  final ScoreResponse? score;
  final ScoreReviewResponse? scoreReviewResponse;
  final bool isReview;

  const QuestionSucessScreen({
    super.key,
    required this.isReview,
    this.score,
    this.scoreReviewResponse,
  });

  @override
  Widget build(BuildContext context) {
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
                  SizedBox(height: 36),
                  HeaderText(
                    text: '${AppString.lesson.tr} ${AppString.completed.tr} ',
                    textColor: AppColors.borderBlueColor,
                  ),
                  SizedBox(height: 8),
                  SubtitleText(
                    subtitle:
                        AppString.goodJobYouNailedEveryQuestionInThisLesson.tr,
                  ),
                  SizedBox(height: 16.h),
                  CongratsPart(
                    headText: 'Woohoo!',
                    image1: AppImages.achievmentEmojiImage,
                    image2: Positioned(
                      top: -90,
                      child: Image.asset(
                        AppImages.achievImage,
                        width: 162,
                        height: 124,
                      ),
                    ),
                    points: isReview
                        ? scoreReviewResponse?.point.toString() ?? '0'
                        : score?.point.toString() ?? '0',
                    subtitleText:
                        AppString.youveUnlockedNewSkillsOnYourJourney.tr,
                    head2Text: AppString.score.tr,

                    subtitle2Text: isReview
                        ? '${scoreReviewResponse?.score ?? 0}'
                        : '${score?.score ?? 0}%',
                    head3Text: AppString.streaks.tr,
                    subtitle3Text: isReview
                        ? ' ${scoreReviewResponse?.streakDaysCount ?? 0}-${getDayText(scoreReviewResponse?.streakDaysCount ?? 0)}'
                        : ' ${score?.streakDaysCount ?? 0}-${getDayText(score?.streakDaysCount ?? 0)}',
                    icon: AppIcons.fireIcon,
                  ),
                  SizedBox(height: 20.h),
                  BlocBuilder<MainBloc, MainState>(
                    builder: (context, state) {
                      return CustomButton(
                        textButton: AppString.letsContinue.tr,
                        onTapButton: isReview
                            ? () async {
                                context.read<MainBloc>().add(
                                  UpdateReviewScore(scoreReviewResponse!),
                                );
                                context.read<MainBloc>().add(
                                  AddUserPoints(scoreReviewResponse!.point),
                                );
                                await Get.offAndToNamed(
                                  AppRoutes.levelLessonsPage,
                                );
                              }
                            : () async {
                                context.read<MainBloc>().add(
                                  UpdateScore(score!),
                                );
                                context.read<MainBloc>().add(
                                  AddUserPoints(score!.point),
                                );
                                await Get.offAndToNamed(
                                  AppRoutes.levelLessonsPage,
                                );
                              },
                        buttonColor: AppColors.borderBlueColor,
                        textButtonColor: AppColors.whiteColor,
                      );
                    },
                  ),
                  // SizedBox(height: 10),
                  CustomButton(
                    textButton: AppString.shareAchievement.tr,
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
