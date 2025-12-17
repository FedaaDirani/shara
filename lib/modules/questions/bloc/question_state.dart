import 'package:equatable/equatable.dart';
import 'package:shrara_app/data/models/questions_model.dart';

import '../../../data/models/question_details.dart';

class QuestionState extends Equatable {
  final int selectedChoice;
  final String selectedQuestion;
  final bool isButtonEnabled;
  final bool isAnswered;
  final bool isCorrect;
  final List<Question> questions;
  final int currentPage;
  final bool isLoading;
  final String error;
  final List<Choice> availableChoices;
  final List<Choice?> selectedSteps;
  final List<Choice> initialChoices;
  final bool isLocked;
  final bool isInitialized;
  final int selectedLeftChoice;
  final int selectedRightChoice;
  final List<int> matchedLeftChoices;
  final List<int> matchedRightChoices;
  final Map<int, bool> verifiedPairs;
  List<Question> wrongQuestions = [];
  List<Map<String, dynamic>> userAnswers;
  final bool isReview;
  final List<QuestionModel> questionDetails;
  final bool isReviewMode;

  QuestionState({
    this.selectedChoice = -1,
    this.selectedQuestion = '',
    this.isButtonEnabled = false,
    this.isAnswered = false,
    this.isCorrect = false,
    this.questions = const [],
    this.currentPage = -1,
    this.isLoading = false,
    this.error = '',
    this.availableChoices = const [],
    this.selectedSteps = const [],
    this.initialChoices = const [],
    this.isLocked = false,
    this.isInitialized = false,
    this.selectedLeftChoice = -1,
    this.selectedRightChoice = -1,
    this.matchedLeftChoices = const [],
    this.matchedRightChoices = const [],
    this.verifiedPairs = const {},
    this.wrongQuestions = const [],
    this.userAnswers = const [],
    this.isReview = false,
    this.questionDetails = const [],
    this.isReviewMode = false,
  });

  QuestionState copyWith({
    String? selectedQuestion,
    int? selectedChoice,
    bool? isButtonEnabled,
    bool? isAnswered,
    bool? isCorrect,
    List<Question>? questions,
    int? currentPage,
    bool? isLoading,
    String? error,
    List<Choice>? availableChoices,
    List<Choice?>? selectedSteps,
    List<Choice>? initialChoices,
    bool? isLocked,
    bool? isInitialized,
    int? selectedLeftChoice,
    int? selectedRightChoice,
    List<int>? matchedLeftChoices,
    List<int>? matchedRightChoices,
    List<Question>? wrongQuestions,
    Map<int, bool>? verifiedPairs,
    List<Map<String, dynamic>>? userAnswers,
    bool? isReview,
    List<QuestionModel>? questionDetails,
    bool? isReviewMode,
  }) {
    return QuestionState(
      selectedQuestion: selectedQuestion ?? this.selectedQuestion,
      selectedChoice: selectedChoice ?? this.selectedChoice,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
      isAnswered: isAnswered ?? this.isAnswered,
      isCorrect: isCorrect ?? this.isCorrect,
      questions: questions ?? this.questions,
      currentPage: currentPage ?? this.currentPage,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      availableChoices: availableChoices ?? this.availableChoices,
      selectedSteps: selectedSteps ?? this.selectedSteps,
      initialChoices: initialChoices ?? this.initialChoices,
      isLocked: isLocked ?? this.isLocked,
      isInitialized: isInitialized ?? this.isInitialized,
      selectedLeftChoice: selectedLeftChoice ?? this.selectedLeftChoice,
      selectedRightChoice: selectedRightChoice ?? this.selectedRightChoice,
      matchedLeftChoices: matchedLeftChoices ?? this.matchedLeftChoices,
      matchedRightChoices: matchedRightChoices ?? this.matchedRightChoices,
      verifiedPairs: verifiedPairs ?? this.verifiedPairs,
      wrongQuestions: wrongQuestions ?? this.wrongQuestions,
      userAnswers: userAnswers ?? this.userAnswers,
      isReview: isReview ?? this.isReview,
      questionDetails: questionDetails ?? this.questionDetails,
      isReviewMode: isReviewMode ?? this.isReviewMode,
    );
  }

  @override
  List<Object?> get props => [
    selectedQuestion,
    selectedChoice,
    isButtonEnabled,
    isAnswered,
    isCorrect,
    questions,
    currentPage,
    isLoading,
    error,
    availableChoices,
    selectedSteps,
    initialChoices,
    isLocked,
    isInitialized,
    selectedLeftChoice,
    selectedRightChoice,
    matchedLeftChoices,
    matchedRightChoices,
    verifiedPairs,
    wrongQuestions,
    userAnswers,
    isReview,
    questionDetails,
    isReviewMode,
  ];
}
