import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_icons.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/header_text.dart' show HeaderText;
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart'
    show CustomButton;
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_plan.dart';

import '../../../core/constants/app_colors.dart' show AppColors;
import '../../../core/constants/app_routes.dart';
import '../../../core/shared/onBoarding_appBar.dart' show onBoardingAppBar;
import '../../../core/shared/subtitle_text.dart';

class Step5ChoosePlan extends StatelessWidget {
  const Step5ChoosePlan({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    final lineWidth = MediaQuery.of(context).size.width;
    return BlocBuilder<OnBoardingBloc, OnBoardingState>(
      builder: (context, state) {
        return Scaffold(
          appBar: onBoardingAppBar(
            width: lineWidth * 0.55,
            text: '5/6',
            isArabic: isArabic,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderText(text: AppString.howDoYouWantToGetStarted.tr),
                SizedBox(height: 8),
                SubtitleText(
                  subtitle: AppString.wellUseThisToPersonalizeYourExperience.tr,
                ),
                SizedBox(height: 24),
                CustomPlan(
                  icon: AppIcons.puzzleIcon,
                  text: AppString.beginnerPlan.tr,
                  title: AppString.buildANewPlanFromScratch.tr,
                  subtitle:
                      AppString.perfectIfYouWantToDesignYourJourneyYourWay.tr,
                  value: 'new plan',
                ),
                SizedBox(height: 16),
                CustomPlan(
                  icon: AppIcons.chartIcon,
                  text: AppString.guidedTest.tr,
                  title: AppString.takeAQuickTest.tr,
                  subtitle:
                      AppString.greatIfYouWantALittleGuidanceAndInsightFirst.tr,
                  value: 'test',
                ),
                Spacer(),
                CustomButton(
                  buttonColor: state.selectedPlan.isNotEmpty
                      ? AppColors.enabledButtonColor
                      : AppColors.lightGreyColor,
                  textButtonColor: state.selectedPlan.isNotEmpty
                      ? AppColors.whiteColor
                      : AppColors.hintTextColor,
                  onTapButton: state.selectedPlan.isNotEmpty
                      ? () {
                          if (state.selectedPlan == 'new plan') {
                            Get.toNamed(AppRoutes.confirmationScreen);
                          } else {
                            return;
                          }
                        }
                      : () {},
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
