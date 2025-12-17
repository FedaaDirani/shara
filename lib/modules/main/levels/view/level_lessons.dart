import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/onBoarding_appBar.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';

import '../../../../data/models/score_model.dart';
import '../widgets/lessons_list.dart';
import '../widgets/level_num_section.dart';

class LevelLessons extends StatelessWidget {
  LevelLessons({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        final lessonIds = state.lessons.map((l) => l.lessonId).toSet();

        final lessonPoints = state.scores
            .where((s) => lessonIds.contains(s.lessonId))
            .fold(0, (sum, s) => sum + s.point);

        final reviewPoints = state.reviewScores.fold(
          0,
          (sum, r) => sum + r.point,
        );

        final levelPoints = lessonPoints + reviewPoints;

        if (state.lessons.isEmpty) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          appBar: onBoardingAppBar(
            title: SizedBox(),
            isArabic: isArabic,
            onPressed: () {
              Get.offAllNamed(AppRoutes.mainPage);
            },
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LevelNumSection(
                    lesson: state.lessons.first,
                    earnedPoints: levelPoints,
                  ),
                  SizedBox(height: 28),
                  Text(
                    AppString.myLessons.tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.titleTextColor,
                    ),
                  ),
                  SizedBox(height: 10),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: state.lessons.length,
                    itemBuilder: (context, index) {
                      final lesson = state.lessons[index];
                      final score = state.scores.firstWhere(
                        (s) => s.lessonId == lesson.lessonId,
                        orElse: () => ScoreResponse(
                          point: 0,
                          score: 0,
                          streakDaysCount: 0,
                          longestStreak: 0,
                          lessonId: lesson.lessonId,
                          lessonCompleted: false,
                          lessonCompletedQuestions: 0,
                          lessonRequiredQuestions: 1,
                          levelId: 0,
                          levelCompleted: false,
                          completedLessonsInLevel: 0,
                          totalLessonsInLevel: 0,
                          nextLessonId: null,
                          nextLessonUnlocked: false,
                          nextLevelId: 0,
                          nextLevelUnlocked: false,
                        ),
                      );

                      return LessonsList(
                        lesson: lesson,
                        scoreResponse: score,
                        index: index,
                        lessons: state.lessons,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
