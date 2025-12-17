import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/data/models/question_details.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_event.dart';
import 'package:shrara_app/modules/questions/bloc/question_state.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/shared/header_text.dart';
import '../../../../core/shared/subtitle_text.dart';

class McqQuestionDetails extends StatelessWidget {
  final QuestionModel questionModel;

  McqQuestionDetails({super.key, required this.questionModel});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuestionBloc, QuestionState>(
      builder: (context, state) {
        return questionModel.imageUrl != null
            ? SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SubtitleText(
                        subtitle: questionModel.typeId == 9
                            ? AppString.mCQ.tr
                            : AppString.visualAnalysis.tr,
                      ),
                      const SizedBox(height: 8),
                      HeaderText(text: questionModel.name, fontSize: 20),
                      const SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        height: 198,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                              '${AppConfig.IMAGE_BASE_URL}${questionModel.imageUrl}',
                            ),
                          ),
                        ),
                        // child: Image.network(
                        //   '${AppConfig.IMAGE_BASE_URL}${questionModel.mediaUrl}',
                        //   height: 120,
                        //   width: 120,
                        //   fit: BoxFit.contain,
                        //   // color: level.isUnlocked ? null : AppColors.lightGreyColor,
                        //   // colorBlendMode: BlendMode.color,
                        //   errorBuilder: (_, __, ___) =>
                        //       Image.asset(AppImages.startImage, height: 55),
                        // ),
                      ),
                      SizedBox(height: 60),

                      ...questionModel.choices.map((choice) {
                        final bool isSelected =
                            state.selectedChoice == choice.id;
                        final bool isAnswered = state.isAnswered;

                        Color bgColor = AppColors.whiteColor;
                        Color borderColor = AppColors.lightGreyColor;

                        if (isAnswered) {
                          if (choice.isCorrect) {
                            bgColor = AppColors.lightGreenColor;
                            borderColor = AppColors.greenColor;
                          } else if (isSelected && !choice.isCorrect) {
                            bgColor = AppColors.lightRedColor;
                            borderColor = AppColors.redColor;
                          }
                        } else if (isSelected) {
                          bgColor = AppColors.lightBlueColor;
                          borderColor = AppColors.borderBlueColor;
                        }

                        return GestureDetector(
                          onTap: isAnswered
                              ? null
                              : () {
                                  context.read<QuestionBloc>().add(
                                    SelectedChoice(choice.id),
                                  );
                                },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            // height: 72,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: borderColor, width: 2),
                              color: bgColor,
                              boxShadow: isSelected && !isAnswered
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
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    choice.text,
                                    style: TextStyle(
                                      fontSize: 16,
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
                                              color:
                                                  AppColors.enabledButtonColor,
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
                      }).toList(),
                    ],
                  ),
                ),
              )
            : Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SubtitleText(
                      subtitle: questionModel.typeId == 9
                          ? AppString.mCQ.tr
                          : AppString.visualAnalysis.tr,
                    ),
                    const SizedBox(height: 8),
                    HeaderText(text: questionModel.name, fontSize: 20),

                    const SizedBox(height: 28),

                    ...questionModel.choices.map((choice) {
                      final bool isSelected = state.selectedChoice == choice.id;
                      final bool isAnswered = state.isAnswered;

                      Color bgColor = AppColors.whiteColor;
                      Color borderColor = AppColors.lightGreyColor;

                      if (isAnswered) {
                        if (choice.isCorrect) {
                          bgColor = AppColors.lightGreenColor;
                          borderColor = AppColors.greenColor;
                        } else if (isSelected && !choice.isCorrect) {
                          bgColor = AppColors.lightRedColor;
                          borderColor = AppColors.redColor;
                        }
                      } else if (isSelected) {
                        bgColor = AppColors.lightBlueColor;
                        borderColor = AppColors.borderBlueColor;
                      }

                      return GestureDetector(
                        onTap: isAnswered
                            ? null
                            : () {
                                context.read<QuestionBloc>().add(
                                  SelectedChoice(choice.id),
                                );
                              },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          // height: 72,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: borderColor, width: 2),
                            color: bgColor,
                            boxShadow: isSelected && !isAnswered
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
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  choice.text,
                                  style: TextStyle(
                                    fontSize: 16,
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
                    }).toList(),
                  ],
                ),
              );
      },
    );
  }
}
