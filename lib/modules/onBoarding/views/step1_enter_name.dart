import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/header_text.dart';
import 'package:shrara_app/core/shared/onBoarding_appBar.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_event.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart';

import '../../../core/shared/subtitle_text.dart';

class Step1EnterName extends StatelessWidget {
  const Step1EnterName({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    final lineWidth = MediaQuery.of(context).size.width;
    return BlocBuilder<OnBoardingBloc, OnBoardingState>(
      builder: (context, state) {
        return Scaffold(
          appBar: onBoardingAppBar(
            width: lineWidth * 0.15,
            text: '1/6',
            isArabic: isArabic,
            leading: SizedBox(),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderText(text: AppString.helloWhatsYourName.tr),
                SizedBox(height: 8),
                SubtitleText(
                  subtitle: AppString.wellUseThisToPersonalizeYourExperience.tr,
                ),
                const SizedBox(height: 36),
                SizedBox(
                  height: 50,
                  child: TextField(
                    onSubmitted: (value) {
                      context.read<OnBoardingBloc>().add(NameChanged(value));
                    },
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    onChanged: (value) {
                      context.read<OnBoardingBloc>().add(NameChanged(value));
                    },
                    decoration: InputDecoration(
                      focusedBorder: InputBorder.none,
                      hintText: AppString.typeHere.tr,
                      hintStyle: TextStyle(
                        fontSize: 32,
                        color: AppColors.hintTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                      border: InputBorder.none,
                    ),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: AppColors.titleTextColor,
                    ),
                  ),
                ),
                const Spacer(),
                CustomButton(
                  onTapButton: state.isButtonEnabled
                      ? () {
                          print('name is: ${state.name}');

                          Get.toNamed(AppRoutes.step2Gender);
                        }
                      : () {},
                  buttonColor: state.isButtonEnabled
                      ? AppColors.enabledButtonColor
                      : AppColors.lightGreyColor,
                  textButtonColor: state.isButtonEnabled
                      ? AppColors.whiteColor
                      : AppColors.hintTextColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
