import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/header_text.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';
import 'package:sizer/sizer.dart';

import '../widgets/challenges_list.dart';
import '../widgets/challenges_text.dart';
import '../widgets/days_container.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/jenny_container.dart';
import '../widgets/scores_container.dart';

class HomePage extends StatelessWidget {
  // final UserProfile userProfile;
  HomePage({
    super.key,
    // required this.userProfile
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(),
      body: BlocBuilder<MainBloc, MainState>(
        builder: (context, state) {
          final userProfile = state.userProfile;
          if (state.isApiLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.error != null) {
            return Center(child: Text(state.error!));
          }
          return ListView(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  HeaderText(text: AppString.myJournal.tr),
                  Image.asset(AppImages.myjournalImage),
                ],
              ),
              SizedBox(height: 12),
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
                AppString.howAreYouFeelingToday.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.titleTextColor,
                ),
              ),
              SizedBox(height: 12),
              JennyContainer(),
              SizedBox(height: 20),
              ChallengesText(),
              SizedBox(height: 4.h),
              ChallengesList(),
            ],
          );
        },
      ),
    );
  }
}
