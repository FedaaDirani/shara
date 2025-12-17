import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_event.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';

class CustomPlan extends StatelessWidget {
  final String icon;
  final String text;
  final String title;
  final String subtitle;
  final String value;

  const CustomPlan({
    super.key,
    required this.icon,
    required this.text,
    required this.title,
    required this.subtitle,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnBoardingBloc, OnBoardingState>(
      builder: (context, state) {
        final bool isSelected = state.selectedPlan == value;
        return GestureDetector(
          onTap: () {
            context.read<OnBoardingBloc>().add(PlanSelected(value));
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            width: double.infinity,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: isSelected
                    ? AppColors.borderBlueColor
                    : AppColors.lightGreyColor,
              ),
              color: isSelected
                  ? AppColors.lightBlueColor
                  : AppColors.whiteColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 125,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: isSelected
                            ? AppColors.borderBlueColor
                            : AppColors.lightBlueColor,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              icon,
                              color: isSelected
                                  ? AppColors.whiteColor
                                  : AppColors.borderBlueColor,
                            ),
                            SizedBox(width: 4),
                            Text(
                              text,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? AppColors.whiteColor
                                    : AppColors.borderBlueColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 4),
                    Container(
                      height: 24,
                      width: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.borderBlueColor
                              : AppColors.lightGreyColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Container(
                          height: 16,
                          width: 16,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.borderBlueColor
                                : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.titleTextColor,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.titleTextColor,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
