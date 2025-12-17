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

class MatchCoupleWidget extends StatefulWidget {
  final Question questionModel;

  MatchCoupleWidget({super.key, required this.questionModel});

  @override
  State<MatchCoupleWidget> createState() => _MatchCoupleWidgetState();
}

class _MatchCoupleWidgetState extends State<MatchCoupleWidget> {
  late List<MatchPair> shuffledRightList;

  @override
  void initState() {
    super.initState();
    shuffledRightList = List.from(widget.questionModel.matchPairs)..shuffle();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuestionBloc, QuestionState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SubtitleText(subtitle: AppString.matchCouple.tr),
                const SizedBox(height: 8),
                HeaderText(text: widget.questionModel.name, fontSize: 20),
                const SizedBox(height: 28),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          // Image.asset(AppImages.rowAImage),
                          ...widget.questionModel.matchPairs
                              .asMap()
                              .entries
                              .map((entry) {
                                final choice = entry.value;
                                // final bool isSelected =
                                //     state.selectedLeftChoice == choice.id;
                                final isSelected =
                                    state.selectedLeftChoice == choice.id;
                                final isMatched = state.matchedLeftChoices
                                    .contains(choice.id);
                                Color bgColor;
                                Color borderColor;
                                if (state.verifiedPairs.containsKey(
                                  choice.id,
                                )) {
                                  bgColor = state.verifiedPairs[choice.id]!
                                      ? AppColors.lightGreenColor
                                      : AppColors.lightRedColor;
                                  borderColor = state.verifiedPairs[choice.id]!
                                      ? AppColors.greenColor
                                      : AppColors.redColor;
                                } else if (state.matchedLeftChoices.contains(
                                      choice.id,
                                    ) ||
                                    state.matchedLeftChoices.contains(
                                      choice.id,
                                    )) {
                                  bgColor = AppColors.lightBlueColor;
                                  borderColor = AppColors.enabledButtonColor;
                                } else {
                                  bgColor = AppColors.whiteColor;
                                  borderColor = AppColors.whiteColor;
                                }

                                return SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.4,
                                  child: GestureDetector(
                                    onTap: isMatched
                                        ? null
                                        : () {
                                            context.read<QuestionBloc>().add(
                                              SelectLeftChoice(choice.id),
                                            );
                                          },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      margin: const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),
                                      decoration: BoxDecoration(
                                        color: bgColor,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: borderColor,
                                          width: 2,
                                        ),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color: Colors.blue
                                                      .withOpacity(0.15),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 3),
                                                ),
                                              ]
                                            : [],
                                      ),
                                      child: Column(
                                        children: [
                                          widget.questionModel.mediaUrl != null
                                              ? Image.asset(
                                                  widget
                                                      .questionModel
                                                      .mediaUrl!,
                                                  height: 60,
                                                  fit: BoxFit.cover,
                                                )
                                              : Image.asset(
                                                  AppImages.talkImage,
                                                  height: 60,
                                                  fit: BoxFit.cover,
                                                ),
                                          const SizedBox(height: 12),
                                          Text(
                                            choice.leftText,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              })
                              .toList(),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          // Image.asset(AppImages.rowBImage),
                          ...shuffledRightList.asMap().entries.map((entry) {
                            final choice = entry.value;
                            // final bool isSelected =
                            //     state.selectedRightChoice == choice.id;
                            final isSelected =
                                state.selectedRightChoice == choice.id;
                            final isMatched = state.matchedRightChoices
                                .contains(choice.id);
                            Color bgColor;
                            Color borderColor;
                            if (state.verifiedPairs.containsKey(choice.id)) {
                              bgColor = state.verifiedPairs[choice.id]!
                                  ? AppColors.lightGreenColor
                                  : AppColors.lightRedColor;
                              borderColor = state.verifiedPairs[choice.id]!
                                  ? AppColors.greenColor
                                  : AppColors.redColor;
                            } else if (state.matchedRightChoices.contains(
                                  choice.id,
                                ) ||
                                state.matchedRightChoices.contains(choice.id)) {
                              bgColor = AppColors.lightBlueColor;
                              borderColor = AppColors.enabledButtonColor;
                            } else {
                              bgColor = AppColors.whiteColor;
                              borderColor = AppColors.whiteColor;
                            }
                            // final bool isMatched = state.matchedLeftChoices
                            //     .contains(choice.id);

                            return SizedBox(
                              width: MediaQuery.of(context).size.width * 0.4,
                              child: GestureDetector(
                                onTap: isMatched
                                    ? null
                                    : () {
                                        context.read<QuestionBloc>().add(
                                          SelectRightChoice(choice.id),
                                        );
                                      },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: bgColor,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: borderColor,
                                      width: 2,
                                    ),
                                    boxShadow: isSelected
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
                                  child: Column(
                                    children: [
                                      widget.questionModel.mediaUrl != null
                                          ? Image.asset(
                                              widget.questionModel.mediaUrl!,
                                              height: 60,
                                              fit: BoxFit.cover,
                                            )
                                          : Image.asset(
                                              AppImages.talkImage,
                                              height: 60,
                                              fit: BoxFit.cover,
                                            ),
                                      const SizedBox(height: 12),
                                      Text(
                                        choice.rightText,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ],
                ),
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
                              margin: const EdgeInsets.only(top: 5, right: 8),
                              width: 24,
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
                              child: state.isCorrect
                                  ? Image.asset(AppImages.doneImage)
                                  : Image.asset(AppImages.alertImage),
                            ),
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

                SizedBox(height: 2.h),

                CustomButton(
                  textButton: state.isAnswered
                      ? AppString.continuee.tr
                      : AppString.submit.tr,
                  onTapButton: () {
                    if (!state.isAnswered &&
                        state.matchedRightChoices.isNotEmpty &&
                        state.matchedLeftChoices.isNotEmpty) {
                      context.read<QuestionBloc>().add(SubmitMatch());
                    } else if (state.isAnswered) {
                      context.read<QuestionBloc>().add(ContiueToNext());
                    }
                  },
                  buttonColor: state.isAnswered
                      ? AppColors.enabledButtonColor
                      : (state.matchedRightChoices.isNotEmpty &&
                                state.matchedLeftChoices.isNotEmpty
                            ? AppColors.enabledButtonColor
                            : AppColors.lightGreyColor),
                  textButtonColor: state.isAnswered
                      ? AppColors.whiteColor
                      : (state.matchedRightChoices.isNotEmpty &&
                                state.matchedLeftChoices.isNotEmpty
                            ? AppColors.whiteColor
                            : AppColors.hintTextColor),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
