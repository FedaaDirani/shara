import 'package:equatable/equatable.dart';
import 'package:shrara_app/data/models/questions_model.dart';

class QuestionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SelectedQuestion extends QuestionEvent {
  final String selectedQuestion;

  SelectedQuestion(this.selectedQuestion);
  @override
  List<Object?> get props => [selectedQuestion];
}

class SelectedChoice extends QuestionEvent {
  final int choiceId;
  SelectedChoice(this.choiceId);
  @override
  List<Object?> get props => [choiceId];
}

class ContiueToNext extends QuestionEvent {}

class LoadQuestions extends QuestionEvent {
  final int lessonId;
  LoadQuestions(this.lessonId);
  List<Object?> get props => [lessonId];
}

class LoadReviewQuestions extends QuestionEvent {
  final int lessonId;
  LoadReviewQuestions(this.lessonId);
  List<Object?> get props => [lessonId];
}

class SubmitAnswer extends QuestionEvent {
  final bool isCorrect;
  SubmitAnswer(this.isCorrect);
  @override
  // TODO: implement props
  List<Object?> get props => [isCorrect];
}

class InitializeOutliningTool extends QuestionEvent {
  final List<Choice> choices;
  InitializeOutliningTool(this.choices);
  @override
  List<Object?> get props => [choices];
}

class SelectChoiceForStep extends QuestionEvent {
  final int stepIndex;
  final Choice choice;
  SelectChoiceForStep(this.stepIndex, this.choice);
  @override
  List<Object?> get props => [stepIndex, choice];
}

class SubmitMatch extends QuestionEvent {}

class UndoStepSelection extends QuestionEvent {
  // final int stepIndex;
  //
  // UndoStepSelection(this.stepIndex);
  // @override
  // List<Object?> get props => [stepIndex];
}

class SelectLeftChoice extends QuestionEvent {
  final int choiceId;
  SelectLeftChoice(this.choiceId);
  @override
  // TODO: implement props
  List<Object?> get props => [choiceId];
}

class SelectRightChoice extends QuestionEvent {
  final int choiceId;
  SelectRightChoice(this.choiceId);
  @override
  // TODO: implement props
  List<Object?> get props => [choiceId];
}

class SubmitAnswerPair extends QuestionEvent {
  final int leftChoiceId;
  final int rightChoiceId;

  SubmitAnswerPair(this.leftChoiceId, this.rightChoiceId);

  @override
  List<Object?> get props => [leftChoiceId, rightChoiceId];
}

class SubmitOutliningTool extends QuestionEvent {}

class SubmitAllAnswers extends QuestionEvent {}

class SubmitAllReviewAnswers extends QuestionEvent {}

class FetchQuestionDetails extends QuestionEvent {
  final int questionId;
  FetchQuestionDetails(this.questionId);
}
