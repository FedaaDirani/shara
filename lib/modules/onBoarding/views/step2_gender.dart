import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_icons.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/header_text.dart' show HeaderText;
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_gender_selection.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/shared/onBoarding_appBar.dart';
import '../../../core/shared/subtitle_text.dart';

class Step2Gender extends StatefulWidget {
  const Step2Gender({super.key});

  @override
  State<Step2Gender> createState() => _Step2GenderState();
}

class _Step2GenderState extends State<Step2Gender> {
  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    final lineWidth = MediaQuery.of(context).size.width;
    return BlocBuilder<OnBoardingBloc, OnBoardingState>(
      builder: (context, state) {
        return Scaffold(
          appBar: onBoardingAppBar(
            width: lineWidth * 0.25,
            text: '2/6',
            isArabic: isArabic,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderText(text: AppString.niceMeetingYouHowDoYouIdentify.tr),
                SizedBox(height: 8),
                SubtitleText(
                  subtitle: AppString.wellUseThisToPersonalizeYourExperience.tr,
                ),
                SizedBox(height: 36),
                CustomGenderSelection(
                  value: 'male',
                  label: AppString.male.tr,
                  icon: AppIcons.maleIcon,
                  // color: Colors.blue,
                ),
                SizedBox(height: 12),
                CustomGenderSelection(
                  value: 'female',
                  label: AppString.female.tr,
                  icon: AppIcons.femaleIcon,
                  // color: Colors.red,
                ),
                const Spacer(),
                CustomButton(
                  buttonColor: state.selectedGender.isNotEmpty
                      ? AppColors.enabledButtonColor
                      : AppColors.lightGreyColor,
                  textButtonColor: state.selectedGender.isNotEmpty
                      ? AppColors.whiteColor
                      : AppColors.hintTextColor,
                  onTapButton: state.selectedGender.isNotEmpty
                      ? () {
                          print('gender is: ${state.selectedGender}');
                          Get.toNamed(AppRoutes.step3Birthday);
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
