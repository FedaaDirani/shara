import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/data/models/question_details.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_event.dart';
import 'package:shrara_app/modules/questions/bloc/question_state.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/shared/header_text.dart';
import '../../../../core/shared/subtitle_text.dart';
import '../widgets/custom_audio.dart';

class CustomChooseQuestionDetails extends StatelessWidget {
  final QuestionModel questionModel;

  const CustomChooseQuestionDetails({super.key, required this.questionModel});

  @override
  Widget build(BuildContext context) {
    TextSpan parseUnderlinedText(String text) {
      final RegExp reg = RegExp(r'</ul\s*>(.*?)<ul>');
      final match = reg.firstMatch(text);

      if (match == null) {
        return TextSpan(text: text);
      }

      final String target = match.group(1)!;
      final String before = text.substring(0, match.start);
      final String after = text.substring(match.end);

      return TextSpan(
        children: [
          TextSpan(text: before),
          TextSpan(
            text: target,
            style: TextStyle(
              backgroundColor: AppColors.greenHighliteColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(text: after),
        ],
        style: const TextStyle(fontSize: 20, color: Colors.black, height: 1.4),
      );
    }

    return BlocBuilder<QuestionBloc, QuestionState>(
      builder: (context, state) {
        return questionModel.typeId == 7 || questionModel.typeId == 2
            ? LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 24,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              questionModel.typeId == 2
                                  ? SubtitleText(
                                      subtitle: AppString.comprehension.tr,
                                    )
                                  : SubtitleText(
                                      subtitle: AppString.listenComprehend.tr,
                                    ),
                              const SizedBox(height: 8),
                              HeaderText(
                                text: questionModel.name,
                                fontSize: 20,
                              ),
                              const SizedBox(height: 28),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    AppImages.jennyListenImage,
                                    width: 70,
                                  ),
                                  AudioWavePlayer(
                                    audioUrl:
                                        "${AppConfig.IMAGE_BASE_URL}${questionModel.audioUrl}",
                                  ),
                                ],
                              ),
                              const SizedBox(height: 28),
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
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                    // height: 72,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: borderColor,
                                        width: 2,
                                      ),
                                      color: bgColor,
                                      boxShadow: isSelected && !isAnswered
                                          ? [
                                              BoxShadow(
                                                color: Colors.blue.withOpacity(
                                                  0.15,
                                                ),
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
                                                      color: AppColors
                                                          .enabledButtonColor,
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

                              SizedBox(height: 50),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              )
            : Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    questionModel.typeId == 4
                        ? SubtitleText(subtitle: AppString.fillInTheBlank.tr)
                        : questionModel.typeId == 13
                        ? SubtitleText(subtitle: AppString.situationAnalysis.tr)
                        : questionModel.typeId == 11
                        ? SubtitleText(subtitle: AppString.phrasingExercise.tr)
                        : questionModel.typeId == 6
                        ? SubtitleText(
                            subtitle: AppString.interactiveSimulation.tr,
                          )
                        : questionModel.typeId == 5
                        ? SubtitleText(subtitle: AppString.guidedQuestion.tr)
                        : questionModel.typeId == 15
                        ? SubtitleText(
                            subtitle: AppString.underlineWordMeaning.tr,
                          )
                        : questionModel.typeId == 3
                        ? SubtitleText(
                            subtitle: AppString.decisionSimulation.tr,
                          )
                        : questionModel.typeId == 12
                        ? SubtitleText(subtitle: AppString.roleSimulation.tr)
                        : SubtitleText(subtitle: ''),
                    const SizedBox(height: 8),
                    questionModel.typeId == 15
                        ? RichText(
                            text: parseUnderlinedText(questionModel.name),
                          )
                        : HeaderText(text: questionModel.name, fontSize: 20),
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
