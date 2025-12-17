import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/data/models/questions_model.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_event.dart';
import 'package:shrara_app/modules/questions/bloc/question_state.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/shared/header_text.dart';
import '../../../../core/shared/subtitle_text.dart';
import '../../../onBoarding/views/widgets/custom_button.dart';
import 'custom_audio.dart';

class CustomChooseQuestionPart extends StatelessWidget {
  final Question questionModel;

  const CustomChooseQuestionPart({super.key, required this.questionModel});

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
                                        "${AppConfig.IMAGE_BASE_URL}${questionModel.mediaUrl}",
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

                              SizedBox(height: 16.h),
                              state.isAnswered
                                  ? Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 15,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: state.isCorrect
                                            ? AppColors.lightGreenColor
                                            : AppColors.lightRedColor,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 5,
                                              right: 8,
                                            ),
                                            width: 24,
                                            height: 24,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: state.isCorrect
                                                  ? AppColors.greenColor
                                                  : AppColors.redColor,
                                              border: Border.all(
                                                color: AppColors.whiteColor,
                                                width: 2,
                                              ),
                                            ),
                                            child: Image.asset(
                                              state.isCorrect
                                                  ? AppImages.doneImage
                                                  : AppImages.alertImage,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                state.isCorrect
                                                    ? AppString.youGotItRight.tr
                                                    : AppString
                                                          .oopsIncorrecAnswer
                                                          .tr,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      AppColors.titleTextColor,
                                                ),
                                              ),
                                              Text(
                                                state.isCorrect
                                                    ? AppString
                                                          .yayLetsMoveToTheNextOne
                                                          .tr
                                                    : AppString
                                                          .noWorriesGiveItAnotherTry
                                                          .tr,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      AppColors.titleTextColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  : const SizedBox(height: 70),

                              const SizedBox(height: 12),

                              CustomButton(
                                textButton: state.isAnswered
                                    ? AppString.continuee.tr
                                    : AppString.submit.tr,
                                onTapButton: () {
                                  if (!state.isAnswered) {
                                    if (state.selectedChoice != -1) {
                                      context.read<QuestionBloc>().add(
                                        SubmitAnswer(state.isCorrect),
                                      );
                                    }
                                  } else {
                                    context.read<QuestionBloc>().add(
                                      ContiueToNext(),
                                    );
                                  }
                                },
                                buttonColor: state.selectedChoice != -1
                                    ? AppColors.enabledButtonColor
                                    : AppColors.lightGreyColor,
                                textButtonColor: state.selectedChoice != -1
                                    ? AppColors.whiteColor
                                    : AppColors.hintTextColor,
                              ),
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

                    Spacer(),
                    state.isAnswered
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: state.isCorrect
                                  ? AppColors.lightGreenColor
                                  : AppColors.lightRedColor,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(
                                    top: 5,
                                    right: 8,
                                  ),
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: state.isCorrect
                                        ? AppColors.greenColor
                                        : AppColors.redColor,
                                    border: Border.all(
                                      color: AppColors.whiteColor,
                                      width: 2,
                                    ),
                                  ),
                                  child: Image.asset(
                                    state.isCorrect
                                        ? AppImages.doneImage
                                        : AppImages.alertImage,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.isCorrect
                                          ? AppString.youGotItRight.tr
                                          : AppString.oopsIncorrecAnswer.tr,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.titleTextColor,
                                      ),
                                    ),
                                    Text(
                                      state.isCorrect
                                          ? AppString.yayLetsMoveToTheNextOne.tr
                                          : AppString
                                                .noWorriesGiveItAnotherTry
                                                .tr,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.titleTextColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                        : const SizedBox(height: 70),

                    const SizedBox(height: 12),

                    CustomButton(
                      textButton: state.isAnswered
                          ? AppString.continuee.tr
                          : AppString.submit.tr,
                      onTapButton: () {
                        if (!state.isAnswered) {
                          if (state.selectedChoice != -1) {
                            final bool selectedIsCorrect = questionModel.choices
                                .firstWhere((c) => c.id == state.selectedChoice)
                                .isCorrect;

                            context.read<QuestionBloc>().add(
                              SubmitAnswer(selectedIsCorrect),
                            );
                          }
                        } else {
                          context.read<QuestionBloc>().add(ContiueToNext());
                        }
                      },

                      buttonColor: state.selectedChoice != -1
                          ? AppColors.enabledButtonColor
                          : AppColors.lightGreyColor,
                      textButtonColor: state.selectedChoice != -1
                          ? AppColors.whiteColor
                          : AppColors.hintTextColor,
                    ),
                  ],
                ),
              );
      },
    );
  }
}
