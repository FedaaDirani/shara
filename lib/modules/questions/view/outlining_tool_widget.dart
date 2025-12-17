import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/data/models/questions_model.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_event.dart';
import 'package:shrara_app/modules/questions/bloc/question_state.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/shared/header_text.dart';
import '../../../../core/shared/subtitle_text.dart';
import '../../../core/constants/app_string.dart';
import '../../onBoarding/views/widgets/custom_button.dart';

class OutliningToolWidget extends StatefulWidget {
  final Question questionModel;

  OutliningToolWidget({super.key, required this.questionModel});

  @override
  State<OutliningToolWidget> createState() => _OutliningToolWidgetState();
}

class _OutliningToolWidgetState extends State<OutliningToolWidget> {
  bool initialized = false;
  double itemWidth = 161;
  double itemHeight = 71;

  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!initialized && widget.questionModel.choices.isNotEmpty) {
      context.read<QuestionBloc>().add(
        InitializeOutliningTool(widget.questionModel.choices),
      );
      initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuestionBloc, QuestionState>(
      builder: (context, state) {
        final steps = state.selectedSteps;
        final isThreeItems = steps.length == 3;

        if (state.selectedSteps.isEmpty &&
            state.availableChoices.isEmpty &&
            widget.questionModel.choices.isNotEmpty) {
          context.read<QuestionBloc>().add(
            InitializeOutliningTool(widget.questionModel.choices),
          );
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

                isThreeItems
                    ? Column(
                        children: List.generate(steps.length, (index) {
                          final step = steps[index];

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
                              // width: itemWidth,
                              height: itemHeight,
                              margin: const EdgeInsets.only(bottom: 16),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: borderColor,
                                  width: 2,
                                ),
                              ),
                              child: _buildStepContent(step, index),
                            ),
                          );
                        }),
                      )
                    : GridView.builder(
                        shrinkWrap: true,
                        itemCount: steps.length,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 24,
                          crossAxisSpacing: 24,
                          childAspectRatio: itemWidth / itemHeight,
                        ),
                        itemBuilder: (context, index) {
                          final step = steps[index];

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
                              width: itemWidth,
                              height: itemHeight,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: borderColor,
                                  width: 2,
                                ),
                              ),
                              child: _buildStepContent(step, index),
                            ),
                          );
                        },
                      ),

                const SizedBox(height: 24),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.availableChoices.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 24,
                    childAspectRatio: itemWidth / itemHeight * 0.7,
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
                SizedBox(height: 4.h),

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
                    : SizedBox(height: 20.h),
                const SizedBox(height: 16),
                CustomButton(
                  textButton: state.isAnswered
                      ? AppString.continuee.tr
                      : AppString.submit.tr,
                  onTapButton: () {
                    if (!state.isAnswered) {
                      if (state.selectedSteps.every((s) => s != null)) {
                        context.read<QuestionBloc>().add(SubmitOutliningTool());
                      }
                    } else {
                      context.read<QuestionBloc>().add(ContiueToNext());
                    }
                  },
                  buttonColor: state.selectedSteps.every((s) => s != null)
                      ? AppColors.enabledButtonColor
                      : AppColors.lightGreyColor,
                  textButtonColor: state.selectedSteps.every((s) => s != null)
                      ? AppColors.whiteColor
                      : AppColors.hintTextColor,
                ),

                CustomButton(
                  textButton: AppString.undo.tr,
                  onTapButton: () {
                    context.read<QuestionBloc>().add(UndoStepSelection());
                  },
                  buttonColor: Colors.transparent,
                  textButtonColor: state.selectedSteps.any((s) => s != null)
                      ? AppColors.enabledButtonColor
                      : AppColors.hintTextColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepContent(step, int index) {
    return step == null
        ? DottedBorder(
            options: RoundedRectDottedBorderOptions(
              radius: Radius.circular(24),
              dashPattern: const [8, 8],
              color: AppColors.lightGreyColor,
              strokeWidth: 2,
            ),
            child: Center(child: Text('Step ${index + 1}')),
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              step.mediaUrl != null
                  ? Image.asset(step.mediaUrl!)
                  : Image.asset(AppImages.alertImage),
              const SizedBox(height: 5),
              Text(
                step.text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.titleTextColor,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
  }
}
