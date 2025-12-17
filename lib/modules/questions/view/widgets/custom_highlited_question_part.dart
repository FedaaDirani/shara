import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../bloc/question_bloc.dart';
import '../../bloc/question_state.dart';

class CustomHighlitedQuestionPart extends StatelessWidget {
  final QuestionModel questionModel;

  CustomHighlitedQuestionPart({super.key, required this.questionModel});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuestionBloc, QuestionState>(
      builder: (context, state) {
        final bool isSelected = state.selectedQuestion == questionModel.value;
        final bool isCorrectAnswer = questionModel.value == 'Foundation';
        final bool isAnswered = state.isAnswered;

        Color borderColor = AppColors.lightGreyColor;
        Color backgroundColor = AppColors.whiteColor;

        if (isSelected && !isAnswered) {
          borderColor = AppColors.enabledButtonColor;
          backgroundColor = AppColors.lightBlueColor;
        }
        if (isAnswered && isCorrectAnswer && state.isCorrect) {
          borderColor = AppColors.greenColor;
          backgroundColor = AppColors.lightGreenColor;
        }
        if (isAnswered && isSelected && !state.isCorrect) {
          borderColor = AppColors.redColor;
          backgroundColor = AppColors.lightRedColor;
        }

        return GestureDetector(
          onTap: () {
            if (!state.isAnswered) {
              // context.read<QuestionBloc>().add(
              //   SelectedQuestion(questionModel.id),
              // );
            }
          },
          child: AnimatedContainer(
            duration: Duration(microseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            margin: const EdgeInsets.symmetric(vertical: 8),
            height: 72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: borderColor, width: 2),
              color: backgroundColor,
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
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(questionModel.icon, width: 20, height: 20),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    questionModel.label,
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

class QuestionModel {
  final String icon;
  final String label;
  final String value;

  QuestionModel({required this.icon, required this.label, required this.value});
}
