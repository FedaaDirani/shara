import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/data/models/question_details.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_event.dart';
import 'package:shrara_app/modules/questions/bloc/question_state.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_string.dart';
import '../../../../core/shared/header_text.dart';
import '../../../../core/shared/subtitle_text.dart';

class OutliningToolDetails extends StatefulWidget {
  final QuestionModel questionModel;

  OutliningToolDetails({super.key, required this.questionModel});

  @override
  State<OutliningToolDetails> createState() => _OutliningToolDetailsState();
}

class _OutliningToolDetailsState extends State<OutliningToolDetails> {
  bool initialized = false;

  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   if (!initialized && widget.questionModel.choices.isNotEmpty) {
  //     context.read<QuestionBloc>().add(
  //       InitializeOutliningTool(widget.questionModel.choices),
  //     );
  //     initialized = true;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuestionBloc, QuestionState>(
      builder: (context, state) {
        if (state.selectedSteps.isEmpty &&
            state.availableChoices.isEmpty &&
            widget.questionModel.choices.isNotEmpty) {
          // context.read<QuestionBloc>().add(
          //   InitializeOutliningTool(widget.questionModel.choices),
          // );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SubtitleText(subtitle: AppString.outliningTool.tr),
                const SizedBox(height: 8),
                HeaderText(text: widget.questionModel.name, fontSize: 20),
                const SizedBox(height: 28),

                GridView.builder(
                  shrinkWrap: true,
                  itemCount: state.selectedSteps.length,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 24,
                  ),
                  itemBuilder: (context, index) {
                    final step = state.selectedSteps[index];

                    Color borderColor = AppColors.lightGreyColor;
                    Color bgColor = AppColors.whiteColor;

                    if (state.isAnswered && step != null) {
                      borderColor = state.isCorrect
                          ? AppColors.greenColor
                          : AppColors.redColor;
                      bgColor = state.isCorrect
                          ? AppColors.lightGreenColor
                          : AppColors.lightRedColor;
                    }

                    return GestureDetector(
                      onTap: step != null && !state.isLocked
                          ? () => context.read<QuestionBloc>().add(
                              UndoStepSelection(),
                            )
                          : null,
                      child: Container(
                        width: 161,
                        height: 71,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: borderColor, width: 2),
                        ),
                        child: step == null
                            ? DottedBorder(
                                options: RoundedRectDottedBorderOptions(
                                  radius: Radius.circular(24),
                                  dashPattern: [8, 8],
                                  color: AppColors.lightGreyColor,
                                  strokeWidth: 2,
                                  strokeCap: StrokeCap.round,
                                ),
                                child: Center(child: Text('Step ${index + 1}')),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  step.mediaUrl != null
                                      ? Image.asset(step.mediaUrl!)
                                      : Image.asset(AppImages.alertImage),
                                  SizedBox(height: 5),
                                  Text(
                                    step.text,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.titleTextColor,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.availableChoices.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 24,
                    // childAspectRatio: 2.5,
                  ),
                  itemBuilder: (context, index) {
                    final choice = state.availableChoices[index];

                    return GestureDetector(
                      onTap: state.isLocked
                          ? null
                          : () {
                              final emptyIndex = state.selectedSteps.indexWhere(
                                (s) => s == null,
                              );
                              if (emptyIndex != -1) {
                                context.read<QuestionBloc>().add(
                                  SelectChoiceForStep(emptyIndex, choice),
                                );
                              }
                            },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: choice.isCorrect
                              ? AppColors.lightGreenColor
                              : AppColors.whiteColor,
                          border: Border.all(
                            color: choice.isCorrect
                                ? AppColors.greenColor
                                : AppColors.lightGreyColor,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            choice.mediaUrl != null
                                ? Image.asset(choice.mediaUrl!)
                                : Image.asset(AppImages.alertImage),
                            const SizedBox(height: 5),
                            Text(
                              choice.text,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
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
                              margin: const EdgeInsets.only(top: 5, right: 8),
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
                                      : AppString.noWorriesGiveItAnotherTry.tr,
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
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}
