import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_event.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';

class CustomLanguageSelection extends StatelessWidget {
  final String value;
  final String label;
  final String icon;

  const CustomLanguageSelection({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnBoardingBloc, OnBoardingState>(
      builder: (context, state) {
        final bool isSelected = state.selectedLanguage == value;

        return GestureDetector(
          onTap: () =>
              context.read<OnBoardingBloc>().add(LanguageSelected(value)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            margin: const EdgeInsets.symmetric(vertical: 8),
            height: 72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? AppColors.borderBlueColor
                    : AppColors.lightGreyColor,
                width: 1,
              ),
              color: isSelected
                  ? AppColors.lightBlueColor
                  : AppColors.whiteColor,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : [],
            ),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(
                        icon,
                        package: 'fl_country_code_picker',
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),

                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.titleTextColor,
                    ),
                  ),
                ),
                Container(
                  height: 24,
                  width: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.enabledButtonColor
                          : AppColors.lightGreyColor,
                      width: 1,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            height: 16,
                            width: 16,
                            decoration: BoxDecoration(
                              color: AppColors.enabledButtonColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
