import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/shared/onBoarding_appBar.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_state.dart';
import 'package:shrara_app/modules/questions/view/match_couple_widget.dart';
import 'package:shrara_app/modules/questions/view/mcq_question_widget.dart';
import 'package:shrara_app/modules/questions/view/widgets/custom_choose_question_part.dart';

import '../bloc/question_event.dart';
import 'outlining_tool_widget.dart';

class ChooseQuestionPage extends StatefulWidget {
  final int lessonId;
  final bool isReview;
  ChooseQuestionPage({
    super.key,
    required this.lessonId,
    this.isReview = false,
  });

  @override
  State<ChooseQuestionPage> createState() => _ChooseQuestionPageState();
}

class _ChooseQuestionPageState extends State<ChooseQuestionPage> {
  final PageController controller = PageController();

  @override
  void initState() {
    super.initState();
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    final isReview = args['isReview'] ?? false;

    if (isReview) {
      context.read<QuestionBloc>().add(LoadReviewQuestions(widget.lessonId));
    } else {
      context.read<QuestionBloc>().add(LoadQuestions(widget.lessonId));
    }
  }
  // context.read<QuestionBloc>().add(LoadQuestions(widget.lessonId));

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isArabic = Directionality.of(context) == TextDirection.rtl;

    return BlocConsumer<QuestionBloc, QuestionState>(
      listener: (context, state) {
        if (controller.hasClients) {
          controller.animateToPage(
            state.currentPage,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
      },
      listenWhen: (previous, current) =>
          previous.currentPage != current.currentPage,
      builder: (context, state) {
        if (state.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.error != null && state.error!.isNotEmpty) {
          return Scaffold(
            appBar: onBoardingAppBar(
              text: '',
              width: (state.currentPage + 1) / state.questions.length,
              isArabic: isArabic,
            ),
            body: Center(child: Text('There is an error: ${state.error}')),
          );
        }

        if (state.questions.isEmpty) {
          return Scaffold(
            appBar: onBoardingAppBar(
              text: '',
              width: (state.currentPage + 1) / state.questions.length,
              isArabic: isArabic,
            ),
            body: const Center(child: Text('No questions available.')),
          );
        }
        return Scaffold(
          appBar: onBoardingAppBar(
            text: '',
            width:
                MediaQuery.of(context).size.width *
                (state.currentPage + 1) /
                state.questions.length *
                0.6,
            isArabic: isArabic,
          ),
          body: PageView.builder(
            controller: controller,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.questions.length,
            itemBuilder: (context, index) {
              final question = state.questions[index];
              if (question.typeId == 8) {
                return MatchCoupleWidget(questionModel: question);
              } else if (question.typeId == 10) {
                return OutliningToolWidget(questionModel: question);
              } else if (question.typeId == 9 || question.typeId == 16) {
                return McqQuestionWidget(questionModel: question);
              }
              return CustomChooseQuestionPart(questionModel: question);
            },
          ),
        );
      },
    );
  }
}
