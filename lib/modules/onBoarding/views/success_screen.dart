import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/core/shared/header_text.dart' show HeaderText;
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_event.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/congrats_part.dart'
    show CongratsPart;
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart';

import '../../../core/constants/app_string.dart' show AppString;
import '../../../core/shared/subtitle_text.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 36),
                  HeaderText(
                    text: AppString.planConfirmed.tr,
                    textColor: AppColors.borderBlueColor,
                  ),
                  SizedBox(height: 8),
                  SubtitleText(
                    subtitle: AppString
                        .getReadyToShineMakeFriendsAndReachYourGoalsWithEase
                        .tr,
                  ),
                  // SizedBox(height: 90),
                  Spacer(flex: 1),
                  Center(
                    child: CongratsPart(
                      headText: AppString.congrats.tr,
                      image1: AppImages.successImage,
                      subtitleText:
                          AppString.yourJourneyBeginsNowMakeItCount.tr,
                      head2Text: AppString.planChoosen.tr,
                      points: '500',
                      subtitle2Text: AppString.beginnerPlan.tr,
                      head3Text: AppString.startDate.tr,
                      subtitle3Text: DateFormat(
                        'd MMM,yyy ',
                      ).format(DateTime.now()),
                    ),
                  ),
                  // Spacer(),
                  // SizedBox(height: 90),
                  Spacer(),
                  CustomButton(
                    textButton: AppString.goToHome.tr,
                    onTapButton: () async {
                      context.read<MainBloc>().add(LoadLevels());
                      await Get.offAndToNamed(AppRoutes.mainPage);
                    },
                    buttonColor: AppColors.borderBlueColor,
                    textButtonColor: AppColors.whiteColor,
                  ),
                  SizedBox(height: 10),
                  CustomButton(
                    textButton: AppString.startMyJourney.tr,
                    onTapButton: () {
                      Get.offAllNamed(AppRoutes.levelsPage);
                    },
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
