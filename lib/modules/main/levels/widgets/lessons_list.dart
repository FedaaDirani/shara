import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/data/models/score_model.dart';
import 'package:shrara_app/data/models/user_lessons.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_event.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_config.dart';

class LessonsList extends StatelessWidget {
  final UserLesson lesson;
  final ScoreResponse? scoreResponse;
  final int index;
  final List<UserLesson> lessons;

  LessonsList({
    super.key,
    required this.lesson,
    this.scoreResponse,
    required this.index,
    required this.lessons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 16),
      margin: EdgeInsetsGeometry.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.lightGreyColor),
        color: lesson.isUnlocked ? AppColors.whiteColor : Colors.grey.shade100,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: scoreResponse!.lessonCompleted
                ? MainAxisAlignment.start
                : MainAxisAlignment.center,
            children: [
              scoreResponse!.lessonCompleted
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 4,
                      ),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),

                      decoration: BoxDecoration(
                        color: AppColors.lightGreenColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 13,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.greenColor,
                              border: Border.all(
                                color: AppColors.whiteColor,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.check_outlined,
                              size: 10,
                              color: AppColors.whiteColor,
                            ),
                          ),
                          SizedBox(width: 3),
                          Text(
                            "Completed",
                            style: TextStyle(
                              color: AppColors.greenColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    )
                  : SizedBox(),

              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Image.network(
                  '${AppConfig.IMAGE_BASE_URL}${lesson.iconUrl}' ??
                      AppImages.connectionImage,
                  width: 60,
                  height: 60,
                  color: lesson.isUnlocked ? null : AppColors.lightGreyColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '${AppString.lesson.tr} ${lesson.lessonId}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: lesson.isUnlocked
                    ? AppColors.titleTextColor
                    : AppColors.hintTextColor,
              ),
            ),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              lesson.name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: lesson.isUnlocked
                    ? AppColors.titleTextColor
                    : AppColors.hintTextColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 10),
          if (scoreResponse!.lessonCompletedQuestions > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                textDirection: TextDirection.ltr,
                children: [
                  Expanded(
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: LinearProgressIndicator(
                        backgroundColor: AppColors.lightGreyColor,
                        // value:
                        //     scoreResponse!.lessonCompletedQuestions /
                        //     scoreResponse!.lessonRequiredQuestions,
                        value:
                            scoreResponse!.lessonCompletedQuestions /
                            scoreResponse!.lessonRequiredQuestions,

                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.enabledButtonColor,
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    '${scoreResponse!.lessonRequiredQuestions} / ${scoreResponse!.lessonCompletedQuestions}',
                    // '${lesson.completedQuestions} / ${lesson.totalQuestions}',
                    style: TextStyle(fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
          lesson.isUnlocked ? SizedBox(height: 20) : SizedBox(),
          lesson.isUnlocked
              ? InkWell(
                  onTap: scoreResponse!.lessonCompleted
                      ? () async {
                          context.read<QuestionBloc>().add(
                            LoadReviewQuestions(lesson.lessonId),
                          );
                          await Get.toNamed(
                            AppRoutes.chooseQuestionPage,
                            arguments: {
                              "lessonId": lesson.lessonId,
                              "isReview": true,
                            },
                          );
                        }
                      : () async {
                          context.read<QuestionBloc>().add(
                            LoadQuestions(lesson.lessonId),
                          );
                          await Get.toNamed(
                            AppRoutes.chooseQuestionPage,
                            arguments: {
                              "lessonId": lesson.lessonId,
                              "isReview": false,
                            },
                          );
                        },

                  child: Container(
                    width: scoreResponse!.lessonCompleted ? 81 : 99,
                    height: scoreResponse!.lessonCompleted ? 46 : 38,
                    alignment: Alignment.center,
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: scoreResponse!.lessonCompleted
                          ? AppColors.lightYelloWColor
                          : AppColors.lightBlueColor,
                    ),
                    child: Text(
                      scoreResponse!.lessonCompleted
                          ? AppString.review.tr
                          : AppString.startNow.tr,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: scoreResponse!.lessonCompleted
                            ? AppColors.lightBrownColor
                            : AppColors.enabledButtonColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : SizedBox(height: 10),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

class Lessons {
  final String icon;
  final String greyicon;
  final String lessonNum;
  final String subtitle;
  final bool isActivate;
  Lessons(
    this.icon,
    this.greyicon,
    this.lessonNum,
    this.subtitle,
    this.isActivate,
  );
}
