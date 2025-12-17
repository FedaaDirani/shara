import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/shared/header_text.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_event.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/goals_bubble.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_string.dart';
import '../../../core/shared/onBoarding_appBar.dart';
import '../../../core/shared/subtitle_text.dart';

class Step4Goals extends StatelessWidget {
  Step4Goals({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final lineWidth = MediaQuery.of(context).size.width;
    final isArabic = Directionality.of(context) == TextDirection.rtl;

    final screenHeight = MediaQuery.of(context).size.height;
    double verticalShift = 380.0;

    final bubblePositions = <BubblePosition>[
      BubblePosition(
        x: screenWidth * 0.00,
        y: screenHeight * 0.06,
        size: screenWidth * 0.40,
      ),

      BubblePosition(
        x: screenWidth * 0.56,
        y: screenHeight * 0.14,
        size: screenWidth * 0.34,
      ),
      BubblePosition(
        x: screenWidth * 0.13,
        y: screenHeight * 0.26,
        size: screenWidth * 0.36,
      ),
      BubblePosition(
        x: screenWidth * 0.43,
        y: screenHeight * 0.02,
        size: screenWidth * 0.26,
      ),
      BubblePosition(
        x: screenWidth * 0.60,
        y: screenHeight * 0.33,
        size: screenWidth * 0.26,
      ),
    ];
    return BlocBuilder<OnBoardingBloc, OnBoardingState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (state.error != null) {
          return Scaffold(body: Center(child: Text('Error: ${state.error}')));
        }
        return Scaffold(
          appBar: onBoardingAppBar(
            width: lineWidth * 0.45,
            text: '4/6',
            isArabic: isArabic,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderText(text: AppString.whatAreYourGoals.tr),
                  SizedBox(height: 8),
                  SubtitleText(
                    subtitle: AppString
                        .pickWhatYoudLikeToImproveYouCanSelectMoreThanOne
                        .tr,
                  ),
                  SizedBox(height: 36),

                  SizedBox(
                    height:
                        (bubblePositions.last.y +
                        ((state.goals.length / bubblePositions.length).floor() *
                            verticalShift) +
                        110),

                    width: MediaQuery.of(context).size.width,
                    child: Stack(
                      children: List.generate(state.goals.length, (index) {
                        final basePos =
                            bubblePositions[index % bubblePositions.length];

                        final repetition = (index / bubblePositions.length)
                            .floor();

                        final goalName = state.goals[index].name;
                        final isSelected = state.selectedGoals.contains(
                          goalName,
                        );

                        return Positioned(
                          left: basePos.x,
                          top: basePos.y + (repetition * verticalShift),
                          child: GestureDetector(
                            onTap: () {
                              context.read<OnBoardingBloc>().add(
                                GoalToggled(goalName),
                              );
                            },
                            child: GoalBubble(
                              text: goalName,
                              isSelected: isSelected,
                              size: basePos.size,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  CustomButton(
                    onTapButton: state.selectedGoals.isNotEmpty
                        ? () {
                            print('selcted goals: ${state.selectedGoals}');
                            Get.toNamed(AppRoutes.step5ChoosePlan);
                          }
                        : () {},
                    buttonColor: state.selectedGoals.isNotEmpty
                        ? AppColors.enabledButtonColor
                        : AppColors.lightGreyColor,
                    textButtonColor: state.selectedGoals.isNotEmpty
                        ? AppColors.whiteColor
                        : AppColors.hintTextColor,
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

class BubblePosition {
  final double x;
  final double y;
  final double size;

  BubblePosition({required this.x, required this.y, required this.size});
}
