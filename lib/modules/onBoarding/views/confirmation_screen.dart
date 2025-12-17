import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/header_text.dart' show HeaderText;
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/confirm_details_part.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart'
    show CustomButton;
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_chart.dart';

import '../../../core/shared/onBoarding_appBar.dart';
import '../../../core/shared/subtitle_text.dart';
import '../bloc/onBoarding_event.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lineWidth = MediaQuery.of(context).size.width;
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return BlocBuilder<OnBoardingBloc, OnBoardingState>(
      builder: (context, state) {
        return Scaffold(
          appBar: onBoardingAppBar(
            width: lineWidth,
            text: '6/6',
            isArabic: isArabic,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderText(text: AppString.youreAllSet.tr),
                SizedBox(height: 8),
                SubtitleText(
                  subtitle: AppString
                      .getReadyToShineMakeFriendsAndReachYourGoalsWithEase
                      .tr,
                ),
                SizedBox(height: 35),

                // Stack(
                //   clipBehavior: Clip.none,
                //   children: [
                //     Image.asset(AppImages.confirmImage, width: double.infinity),
                //     Positioned(
                //       top: -8,
                //       child: Image.asset(AppImages.pointImage),
                //     ),
                //     Positioned(
                //       bottom: 20,
                //       right: 300,
                //       child: Container(
                //         padding: EdgeInsets.symmetric(
                //           horizontal: 12,
                //           vertical: 6,
                //         ),
                //         width: 55,
                //
                //         decoration: BoxDecoration(
                //           borderRadius: BorderRadius.circular(34),
                //           color: AppColors.enabledButtonColor,
                //         ),
                //         child: Text(
                //           AppString.now.tr,
                //           textAlign: TextAlign.center,
                //           style: TextStyle(
                //             fontSize: 16,
                //             fontWeight: FontWeight.w600,
                //             color: AppColors.whiteColor,
                //           ),
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                SizedBox(
                  height: 160,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(34),
                          color: AppColors.enabledButtonColor,
                        ),
                        child: Text(
                          AppString.youllBeHereWithUs.tr,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ),

                      CustomPaint(
                        size: const Size(double.infinity, 190),
                        painter: ProgressChartPainter(),
                      ),

                      Positioned(
                        left: 0,
                        bottom: 8,
                        child: Container(
                          width: 51,
                          height: 27,
                          alignment: Alignment.center,
                          // padding: const EdgeInsets.symmetric(
                          //   horizontal: 10,
                          //   vertical: 6,
                          // ),
                          decoration: BoxDecoration(
                            color: AppColors.enabledButtonColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            AppString.now.tr,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 1,
                        top: 38,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.enabledButtonColor,
                              width: 5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                ConfirmDetailsPart(),

                Spacer(),
                state.isLoading
                    ? CustomButton(
                        onTapButton: () {},
                        buttonColor: AppColors.lightGreyColor,
                        textButtonColor: AppColors.whiteColor,
                        loading: Center(child: CircularProgressIndicator()),
                      )
                    : CustomButton(
                        buttonColor: AppColors.enabledButtonColor,
                        textButtonColor: AppColors.whiteColor,

                        onTapButton: () {
                          context.read<OnBoardingBloc>().add(
                            SubmitRegistration(),
                          );
                          // Get.to(SuccessScreen());
                        },
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}
