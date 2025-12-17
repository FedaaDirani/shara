import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart';
import 'package:shrara_app/modules/questions/view/question_details/custom_choose_question_details.dart';
import 'package:shrara_app/modules/questions/view/question_details/match_couple_details.dart';
import 'package:shrara_app/modules/questions/view/question_details/mcq_question_details.dart';
import 'package:shrara_app/modules/questions/view/question_details/outlining_tool_details.dart';

import '../../bloc/question_bloc.dart';
import '../../bloc/question_event.dart';
import '../../bloc/question_state.dart';

class QuestionDetailsPage extends StatefulWidget {
  @override
  _QuestionDetailsPageState createState() => _QuestionDetailsPageState();
}

class _QuestionDetailsPageState extends State<QuestionDetailsPage> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Get Question Details")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: "Enter Question ID",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 15),

              CustomButton(
                onTapButton: () {
                  final id = int.tryParse(controller.text);
                  if (id != null) {
                    context.read<QuestionBloc>().add(FetchQuestionDetails(id));
                  }
                },
                buttonColor: AppColors.enabledButtonColor,
                textButtonColor: AppColors.whiteColor,
              ),

              SizedBox(height: 20),

              BlocBuilder<QuestionBloc, QuestionState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return CircularProgressIndicator();
                  } else if (state.error.isNotEmpty) {
                    return Text(
                      state.error,
                      style: TextStyle(color: Colors.red),
                    );
                  } else if (state.questionDetails.isNotEmpty) {
                    final question = state.questionDetails.first;
                    if (question.typeId == 8) {
                      return MatchCoupleDetails(questionModel: question);
                    } else if (question.typeId == 10) {
                      return OutliningToolDetails(questionModel: question);
                    } else if (question.typeId == 9 || question.typeId == 16) {
                      return McqQuestionDetails(questionModel: question);
                    }
                    return CustomChooseQuestionDetails(questionModel: question);
                  }
                  return SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
