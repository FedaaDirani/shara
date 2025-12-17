import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/header_text.dart' show HeaderText;
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_event.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart'
    show CustomButton;

import '../../../core/constants/app_colors.dart' show AppColors;
import '../../../core/constants/app_routes.dart';
import '../../../core/shared/onBoarding_appBar.dart' show onBoardingAppBar;
import '../../../core/shared/subtitle_text.dart';

class Step3Birthday extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    int calculateAge(DateTime birthDate) {
      final today = DateTime.now();
      int age = today.year - birthDate.year;

      if (today.month < birthDate.month ||
          (today.month == birthDate.month && today.day < birthDate.day)) {
        age--;
      }

      return age;
    }

    final lineWidth = MediaQuery.of(context).size.width;
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return BlocBuilder<OnBoardingBloc, OnBoardingState>(
      builder: (context, state) {
        return Scaffold(
          appBar: onBoardingAppBar(
            width: lineWidth * 0.35,
            text: '3/6',
            isArabic: isArabic,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderText(text: AppString.whensYourBirthday.tr),
                SizedBox(height: 8),
                SubtitleText(
                  subtitle: AppString.wellUseThisToPersonalizeYourExperience.tr,
                ),
                SizedBox(height: 24),

                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: DateTime.now(),
                    onDateTimeChanged: (newDate) {
                      context.read<OnBoardingBloc>().add(DateSelected(newDate));
                      print(
                        'selcted Date: ${state.selectedDate.toLocal().toString().split(' ')[0]}',
                      );
                    },
                    itemExtent: 50,
                    maximumDate: DateTime.now(),
                    minimumDate: DateTime(1950),
                    dateOrder: DatePickerDateOrder.dmy,
                  ),
                ),

                Spacer(),
                CustomButton(
                  onTapButton: () {
                    final selectedDate = state.selectedDate;
                    final age = calculateAge(selectedDate);

                    if (age < 12) {
                      Get.snackbar(
                        AppString.error.tr,
                        AppString.youMustBeAtLeast12YearsOld.tr,
                        backgroundColor: AppColors.redColor,
                        colorText: Colors.white,
                      );
                      return;
                    }

                    Get.toNamed(AppRoutes.step4Goals);
                  },
                  buttonColor: AppColors.enabledButtonColor,
                  textButtonColor: AppColors.whiteColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
