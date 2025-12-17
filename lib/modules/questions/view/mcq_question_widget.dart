import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/data/models/questions_model.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_event.dart';
import 'package:shrara_app/modules/questions/bloc/question_state.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/shared/header_text.dart';
import '../../../../core/shared/subtitle_text.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/constants/app_images.dart';
import '../../onBoarding/views/widgets/custom_button.dart';

class McqQuestionWidget extends StatelessWidget {
  final Question questionModel;

  McqQuestionWidget({super.key, required this.questionModel});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuestionBloc, QuestionState>(
      builder: (context, state) {
        return questionModel.mediaUrl != null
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
                              '${AppConfig.IMAGE_BASE_URL}${questionModel.mediaUrl}',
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
                      SizedBox(height: 6.h),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                            ? AppString
                                                  .yayLetsMoveToTheNextOne
                                                  .tr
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

                      SizedBox(height: 2.h),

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

                    Spacer(),
                    SizedBox(height: 50),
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
                            context.read<QuestionBloc>().add(
                              SubmitAnswer(state.isCorrect),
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
