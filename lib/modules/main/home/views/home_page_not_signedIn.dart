import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/shared/header_text.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';

import '../../../../core/constants/app_string.dart';
import '../../../../data/models/user_profile.dart';
import '../widgets/challenges_list.dart';
import '../widgets/challenges_text.dart';
import '../widgets/days_container.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/jenny_container.dart';
import '../widgets/scores_container.dart';
import '../widgets/social_container.dart';

class HomePageNotSignedin extends StatelessWidget {
  final UserProfile userProfile;
  HomePageNotSignedin({super.key, required this.userProfile});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        return Scaffold(
          appBar: HomeAppBar(),
          body: BlocBuilder<MainBloc, MainState>(
            builder: (context, state) {
              return ListView(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                children: [
                  HeaderText(text: 'My Journal'),
                  SizedBox(height: 12),
                  SocialContainer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ScoresContainer(
                        title: AppString.levels.tr,
                        titleNum: userProfile.levelsUnlocked,
                        subtitle: AppString.unlocked.tr,
                        containerColor: AppColors.lightBlueColor,
                        textColor: AppColors.turquazeColor,
                      ),
                      ScoresContainer(
                        title: AppString.points.tr,
                        titleNum: userProfile.points,
                        subtitle: AppString.earned.tr,
                        containerColor: AppColors.mangoColor,
                        textColor: AppColors.brownColor,
                      ),
                      ScoresContainer(
                        title: AppString.challenges.tr,
                        titleNum: userProfile.challenges,
                        subtitle: AppString.crushed.tr,
                        containerColor: AppColors.pinkColor,
                        textColor: AppColors.purble2Color,
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  DaysContainer(weeklyStreak: userProfile.weeklyStreak),
                  SizedBox(height: 16),
                  Text(
                    'How are you feeling today?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.titleTextColor,
                    ),
                  ),
                  SizedBox(height: 12),
                  JennyContainer(),
                  SizedBox(height: 16),
                  ChallengesText(),
                  SizedBox(height: 16),
                  ChallengesList(),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
