import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/data/models/score_Review_response.dart';
import 'package:shrara_app/data/repositories/auth_repo.dart';
import 'package:shrara_app/modules/questions/bloc/question_event.dart';
import 'package:shrara_app/modules/questions/bloc/question_state.dart';

import '../../../core/shared/audio_controller.dart';
import '../../../data/models/question_details.dart';
import '../../../data/models/questions_model.dart';
import '../../../data/models/score_model.dart';
import '../../main/bloc/main_bloc.dart';
import '../../main/bloc/main_event.dart';

class QuestionBloc extends Bloc<QuestionEvent, QuestionState> {
  final AuthRepo authRepo;
  final AudioPlayer audioPlayer = AudioPlayer();
  QuestionBloc(this.authRepo) : super(QuestionState()) {
    on<SelectedQuestion>(onSelectedQuestion);
    on<SelectedChoice>(onSelectedChoice);
    on<SubmitAnswer>(onSubmitAnswer);
    on<ContiueToNext>(onContinueToNext);
    on<LoadQuestions>(onLoadQuestions);
    on<LoadReviewQuestions>(onLoadReviewQuestions);
    on<InitializeOutliningTool>(onInitializeOutliningTool);
    on<SelectChoiceForStep>(onSelectedChoiceForStep);
    on<UndoStepSelection>(onUndoStepSelection);
    on<SelectRightChoice>(onSelectedRightChoice);
    on<SelectLeftChoice>(onSelectedLeftChoice);
    on<SubmitMatch>(onSubmitMatch);
    on<SubmitOutliningTool>(onSubmittingOutliningTools);
    on<SubmitAllAnswers>(onSubmitAllAnswers);
    on<FetchQuestionDetails>(onFetchQuestionDetails);
    on<SubmitAllReviewAnswers>(onSubmitAllReviewAnswers);
  }

  void onSelectedQuestion(SelectedQuestion event, Emitter<QuestionState> emit) {
    final isButtonEnabled = event.selectedQuestion.isNotEmpty;
    emit(
      state.copyWith(
        selectedQuestion: event.selectedQuestion,
        isButtonEnabled: true,
      ),
    );
  }

  void onSelectedChoice(SelectedChoice event, Emitter<QuestionState> emit) {
    emit(
      state.copyWith(selectedChoice: event.choiceId, isButtonEnabled: false),
    );
  }

  void onSelectedRightChoice(
    SelectRightChoice event,
    Emitter<QuestionState> emit,
  ) {
    final newRight = [event.choiceId];
    emit(state.copyWith(matchedRightChoices: newRight));
  }

  // void onSubmitMatch(SubmitMatch event, Emitter<QuestionState> emit) {
  //   final left = state.matchedLeftChoices.first;
  //   final right = state.matchedRightChoices.first;
  //
  //   final isCorrect = state.questions[state.currentPage].matchPairs.any(
  //     (pair) => pair.id == left && pair.id == right,
  //   );
  //
  //   final newVerified = Map<int, bool>.from(state.verifiedPairs);
  //   newVerified[left] = isCorrect;
  //
  //   List<Question> updatedWrong = List.from(state.wrongQuestions);
  //   if (isCorrect == false &&
  //       newVerified.length ==
  //           state.questions[state.currentPage].matchPairs.length) {
  //     updatedWrong.add(state.questions[state.currentPage]);
  //   }
  //
  //   emit(
  //     state.copyWith(
  //       verifiedPairs: newVerified,
  //       matchedRightChoices: [],
  //       matchedLeftChoices: [],
  //       isAnswered:
  //           newVerified.length ==
  //           state.questions[state.currentPage].matchPairs.length,
  //       isLocked: !isCorrect,
  //       isCorrect: isCorrect,
  //       wrongQuestions: updatedWrong,
  //     ),
  //   );
  // }

  // void onSubmitMatch(SubmitMatch event, Emitter<QuestionState> emit) {
  //   // الحصول على أول عناصر الـ matched
  //   final left = state.matchedLeftChoices.first;
  //   final right = state.matchedRightChoices.first;
  //
  //   // تحقق من صحة التوصيل
  //   final isCorrect = state.questions[state.currentPage].matchPairs.any(
  //     (pair) => pair.id == left && pair.id == right,
  //   );
  //
  //   // تحديث verifiedPairs
  //   final newVerified = Map<int, bool>.from(state.verifiedPairs);
  //   newVerified[left] = isCorrect;
  //
  //   // تحديث wrongQuestions إذا الخطأ حصل
  //   List<Question> updatedWrong = List.from(state.wrongQuestions);
  //   if (!isCorrect) {
  //     updatedWrong.add(state.questions[state.currentPage]);
  //   }
  //
  //   // Emit الحالة مباشرة بعد الضغط على أي زوج
  //   emit(
  //     state.copyWith(
  //       verifiedPairs: newVerified,
  //       matchedLeftChoices: [],
  //       matchedRightChoices: [],
  //       isAnswered: true, // تعتبر الإجابة النهائية
  //       isCorrect: isCorrect,
  //       isLocked: true, // لا يمكن اختيار المزيد
  //       wrongQuestions: updatedWrong,
  //     ),
  //   );
  // }

  void onSelectedLeftChoice(
    SelectLeftChoice event,
    Emitter<QuestionState> emit,
  ) {
    final newLeft = [event.choiceId];
    emit(state.copyWith(matchedLeftChoices: newLeft));
  }

  // void onContinueToNext(ContiueToNext event, Emitter<QuestionState> emit) {
  //   int nextPage = state.currentPage + 1;
  //
  //   if (nextPage < state.questions.length) {
  //     emit(
  //       state.copyWith(
  //         currentPage: nextPage,
  //         selectedChoice: -1,
  //         isButtonEnabled: false,
  //         selectedLeftChoice: -1,
  //         selectedRightChoice: -1,
  //         matchedLeftChoices: [],
  //         matchedRightChoices: [],
  //         verifiedPairs: {},
  //         isAnswered: false,
  //         isCorrect: false,
  //         availableChoices: [],
  //         selectedSteps: [],
  //       ),
  //     );
  //     return;
  //   }
  //
  //   if (state.wrongQuestions.isNotEmpty) {
  //     final updatedQuestions = List<Question>.from(state.questions)
  //       ..addAll(state.wrongQuestions);
  //
  //     emit(
  //       state.copyWith(
  //         questions: updatedQuestions,
  //         wrongQuestions: [],
  //         currentPage: state.questions.length,
  //         selectedChoice: -1,
  //         isButtonEnabled: false,
  //         selectedLeftChoice: -1,
  //         selectedRightChoice: -1,
  //         matchedLeftChoices: [],
  //         matchedRightChoices: [],
  //         verifiedPairs: {},
  //         isAnswered: false,
  //         isCorrect: false,
  //         availableChoices: [],
  //         selectedSteps: [],
  //         initialChoices: [],
  //       ),
  //     );
  //     return;
  //   }
  //
  //   emit(
  //     state.copyWith(
  //       selectedChoice: -1,
  //       selectedLeftChoice: -1,
  //       selectedRightChoice: -1,
  //       matchedLeftChoices: [],
  //       matchedRightChoices: [],
  //       verifiedPairs: {},
  //       isAnswered: false,
  //       isCorrect: false,
  //       isButtonEnabled: false,
  //       selectedSteps: [],
  //       availableChoices: [],
  //       initialChoices: [],
  //     ),
  //   );
  //   if (state.wrongQuestions.isEmpty) {
  //     add(SubmitAllAnswers());
  //   }
  // }
  void onContinueToNext(ContiueToNext event, Emitter<QuestionState> emit) {
    int nextPage = state.currentPage + 1;

    if (nextPage < state.questions.length) {
      emit(
        state.copyWith(
          currentPage: nextPage,
          selectedChoice: -1,
          isButtonEnabled: false,
          selectedLeftChoice: -1,
          selectedRightChoice: -1,
          matchedLeftChoices: [],
          matchedRightChoices: [],
          verifiedPairs: {},
          isAnswered: false,
          isCorrect: false,
          availableChoices: [],
          selectedSteps: [],
        ),
      );
      return;
    }

    if (state.wrongQuestions.isNotEmpty) {
      final updatedQuestions = List<Question>.from(state.questions)
        ..addAll(state.wrongQuestions);

      emit(
        state.copyWith(
          questions: updatedQuestions,
          wrongQuestions: [],
          currentPage: state.questions.length,
          selectedChoice: -1,
          isButtonEnabled: false,
          selectedLeftChoice: -1,
          selectedRightChoice: -1,
          matchedLeftChoices: [],
          matchedRightChoices: [],
          verifiedPairs: {},
          isAnswered: false,
          isCorrect: false,
          availableChoices: [],
          selectedSteps: [],
          initialChoices: [],
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        selectedChoice: -1,
        selectedLeftChoice: -1,
        selectedRightChoice: -1,
        matchedLeftChoices: [],
        matchedRightChoices: [],
        verifiedPairs: {},
        isAnswered: false,
        isCorrect: false,
        isButtonEnabled: false,
        selectedSteps: [],
        availableChoices: [],
        initialChoices: [],
      ),
    );

    if (state.isReview ?? false) {
      add(SubmitAllReviewAnswers());
    } else {
      add(SubmitAllAnswers());
    }
  }

  void onSubmitAllAnswers(
    SubmitAllAnswers event,
    Emitter<QuestionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      final prefs = await SharedPreferences.getInstance();
      final savedUser = prefs.getString('userId');
      final savedSessionId = prefs.getString('sessionId');
      if (savedUser == null) {
        emit(state.copyWith(isLoading: false, error: 'User Id not found'));
        return;
      }
      if (savedSessionId == null) {
        emit(state.copyWith(isLoading: false, error: 'Session Id not found'));
        return;
      }
      final requestBody = state.userAnswers;
      final response = await authRepo.submitAnswers(
        savedUser,
        savedSessionId,
        requestBody,
      );
      if (response.statusCode == 200) {
        final scoreResponse = ScoreResponse.fromJson(response.data);

        final prefs = await SharedPreferences.getInstance();
        prefs.setString(
          'score_${scoreResponse.lessonId}',
          jsonEncode(scoreResponse.toJson()),
        );

        final mainBloc = Get.context!.read<MainBloc>();
        mainBloc.add(UpdateScore(scoreResponse));

        emit(state.copyWith(isLoading: false));

        if (scoreResponse.score < 50) {
          Get.offAllNamed(
            AppRoutes.offTrackPage,
            arguments: {'isReview': false, 'scoreResponse': scoreResponse},
          );
        } else {
          Get.offAllNamed(
            AppRoutes.questionSuccessPage,
            arguments: {'isReview': false, 'scoreResponse': scoreResponse},
          );
        }
      } else {
        emit(state.copyWith(isLoading: false, error: 'Failed to load answers'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
      print(e.toString());
    }
  }

  void onSubmitAllReviewAnswers(
    SubmitAllReviewAnswers event,
    Emitter<QuestionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      final prefs = await SharedPreferences.getInstance();
      final savedUser = prefs.getString('userId');
      final savedSessionId = prefs.getString('sessionId');
      if (savedUser == null) {
        emit(state.copyWith(isLoading: false, error: 'User Id not found'));
        return;
      }
      if (savedSessionId == null) {
        emit(state.copyWith(isLoading: false, error: 'Session Id not found'));
        return;
      }
      final requestBody = state.userAnswers;
      final response = await authRepo.submitReviewAnswers(
        savedUser,
        savedSessionId,
        requestBody,
      );
      if (response.statusCode == 200) {
        final scoreReviewResponse = ScoreReviewResponse.fromJson(response.data);
        print('is Review: ${state.isReview}');
        print('Parsed Review Score: ${scoreReviewResponse.score}');
        print('Parsed Review Streak: ${scoreReviewResponse.streakDaysCount}');

        emit(state.copyWith(isLoading: false));

        if (scoreReviewResponse.score < 50) {
          Get.offAllNamed(
            AppRoutes.offTrackPage,
            arguments: {
              'isReview': true,
              'scoreReview': scoreReviewResponse,
              'scoreResponse': ScoreResponse(
                score: 0,
                point: 0,
                streakDaysCount: 0,
                longestStreak: 0,
                lessonId: 0,
                lessonCompleted: false,
                lessonCompletedQuestions: 0,
                lessonRequiredQuestions: 1,
                levelId: 0,
                levelCompleted: false,
                completedLessonsInLevel: 0,
                totalLessonsInLevel: 0,
                nextLessonId: null,
                nextLessonUnlocked: false,
                nextLevelId: 0,
                nextLevelUnlocked: false,
              ),
            },
          );
        } else {
          Get.offAllNamed(
            AppRoutes.questionSuccessPage,
            arguments: {
              'isReview': true,
              'scoreReview': scoreReviewResponse,
              'scoreResponse': ScoreResponse(
                score: 0,
                point: 0,
                streakDaysCount: 0,
                longestStreak: 0,
                lessonId: 0,
                lessonCompleted: false,
                lessonCompletedQuestions: 0,
                lessonRequiredQuestions: 1,
                levelId: 0,
                levelCompleted: false,
                completedLessonsInLevel: 0,
                totalLessonsInLevel: 0,
                nextLessonId: null,
                nextLessonUnlocked: false,
                nextLevelId: 0,
                nextLevelUnlocked: false,
              ),
            },
          );
        }
      } else {
        emit(state.copyWith(isLoading: false, error: 'Failed to load answers'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
      print(e.toString());
    }
  }

  List<Map<String, dynamic>> buildAnswersRequest(QuestionState state) {
    return state.userAnswers;
  }

  void onLoadQuestions(LoadQuestions event, Emitter<QuestionState> emit) async {
    try {
      emit(state.copyWith(isLoading: true));

      final prefs = await SharedPreferences.getInstance();
      final savedUser = prefs.getString('userId');

      if (savedUser == null) {
        emit(state.copyWith(isLoading: false, error: 'User Id not found'));
        return;
      }

      final response = await authRepo.getQuestions(savedUser, event.lessonId);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;
        final sessionId = data['sessionId'];
        if (sessionId != null) {
          await prefs.setString('sessionId', sessionId);
          print('Session Id: $sessionId');
        }

        final getQuestion = GetQuestion.fromJson(data);

        final questions = getQuestion.question;

        emit(
          state.copyWith(
            questions: questions,
            currentPage: 0,
            isLoading: false,
          ),
        );
      } else {
        emit(
          state.copyWith(isLoading: false, error: 'Failed to load questions'),
        );
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
      print(e.toString());
    }
  }

  void onLoadReviewQuestions(
    LoadReviewQuestions event,
    Emitter<QuestionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));

      final prefs = await SharedPreferences.getInstance();
      final savedUser = prefs.getString('userId');

      if (savedUser == null) {
        emit(state.copyWith(isLoading: false, error: 'User Id not found'));
        return;
      }

      final response = await authRepo.getReviewQuestions(
        savedUser,
        event.lessonId,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;
        final sessionId = data['sessionId'];
        if (sessionId != null) {
          await prefs.setString('sessionId', sessionId);
          print('Session Id: $sessionId');
          print('review : ${state.isReview}');
        }

        final getQuestion = GetQuestion.fromJson(data);

        final questions = getQuestion.question;

        emit(
          state.copyWith(
            questions: questions,
            currentPage: 0,
            isLoading: false,
            isReview: true,
          ),
        );
      } else {
        emit(
          state.copyWith(isLoading: false, error: 'Failed to load questions'),
        );
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
      print(e.toString());
    }
  }

  void onSubmitAnswer(SubmitAnswer event, Emitter<QuestionState> emit) async {
    final currentQuestion = state.questions[state.currentPage];

    if (hasAnsweredBefore(currentQuestion.id) && state.isCorrect) {
      emit(state.copyWith(isAnswered: true));
      return;
    }

    final selectedChoice = currentQuestion.choices.firstWhere(
      (c) => c.id == state.selectedChoice,
      orElse: () => Choice.empty(),
    );

    final isCorrect = selectedChoice.isCorrect;
    if (isCorrect) {
      await AudioController.play('audio/true_audio.mp3');
    } else {
      await AudioController.play('audio/false_audio.mp3');
    }

    final updatedUserAnswer = List<Map<String, dynamic>>.from(state.userAnswers)
      ..add({
        "questionId": currentQuestion.id,
        "userAnswers": [state.selectedChoice],
      });

    List<Question> updatedWrong = List.from(state.wrongQuestions);
    if (!isCorrect) updatedWrong.add(currentQuestion);

    emit(
      state.copyWith(
        isAnswered: true,
        isCorrect: isCorrect,
        wrongQuestions: updatedWrong,
        userAnswers: updatedUserAnswer,
      ),
    );
  }

  bool hasAnsweredBefore(int questionId) {
    return state.userAnswers.any((a) => a["questionId"] == questionId);
  }

  void onSubmitMatch(SubmitMatch event, Emitter<QuestionState> emit) async {
    final leftId = state.matchedLeftChoices.first;
    final rightId = state.matchedRightChoices.first;

    final currentQuestion = state.questions[state.currentPage];

    final isCurrentCorrect = currentQuestion.matchPairs.any(
      (pair) => pair.id == leftId && pair.id == rightId,
    );

    final newVerified = Map<int, bool>.from(state.verifiedPairs);
    newVerified[leftId] = isCurrentCorrect;

    final newMatchedLeft = <int>[];
    final newMatchedRight = <int>[];

    if (isCurrentCorrect) {
      await audioPlayer.play(AssetSource("audio/true_audio.mp3"));
    } else {
      await audioPlayer.play(AssetSource("audio/false_audio.mp3"));
    }

    bool isFinalAnswered =
        newVerified.length == currentQuestion.matchPairs.length;

    bool isFinalCorrect = isFinalAnswered
        ? !newVerified.values.contains(false)
        : false;

    List<Question> updatedWrong = List.from(state.wrongQuestions);
    if (isFinalAnswered && !isFinalCorrect) {
      updatedWrong.add(currentQuestion);
    }

    if (!hasAnsweredBefore(currentQuestion.id) && isFinalAnswered) {
      final matchAnswers = newVerified.entries.map((entry) {
        final pairId = entry.key;

        final actualRightId = state.questions[state.currentPage].matchPairs
            .firstWhere((p) => p.id == pairId)
            .id;

        final selectedRightText = currentQuestion.matchPairs
            .firstWhere((p) => p.id == actualRightId)
            .rightText;

        return {"pairId": pairId, "selectedRight": selectedRightText};
      }).toList();

      final updatedUserAnswers = List<Map<String, dynamic>>.from(
        state.userAnswers,
      )..add({"questionId": currentQuestion.id, "matchAnswers": matchAnswers});

      emit(state.copyWith(userAnswers: updatedUserAnswers));
    }

    emit(
      state.copyWith(
        verifiedPairs: newVerified,
        matchedLeftChoices: newMatchedLeft,
        matchedRightChoices: newMatchedRight,
        isAnswered: isFinalAnswered,
        isCorrect: isFinalCorrect,
        wrongQuestions: updatedWrong,
      ),
    );
  }

  void onInitializeOutliningTool(
    InitializeOutliningTool event,
    Emitter<QuestionState> emit,
  ) {
    final initial = List<Choice>.from(event.choices);
    final available = List<Choice>.from(event.choices);
    final steps = List<Choice?>.filled(event.choices.length, null);

    emit(
      state.copyWith(
        initialChoices: initial,
        availableChoices: available,
        selectedSteps: steps,
        isLocked: false,
        isCorrect: false,
        isAnswered: false,
      ),
    );
  }

  void onSelectedChoiceForStep(
    SelectChoiceForStep event,
    Emitter<QuestionState> emit,
  ) {
    if (state.isLocked) return;

    if (state.selectedSteps.every((s) => s != null)) return;

    final newAvailable = List<Choice>.from(state.availableChoices)
      ..removeWhere((c) => c.id == event.choice.id);

    final newSteps = List<Choice?>.from(state.selectedSteps);
    if (event.stepIndex < 0 || event.stepIndex >= newSteps.length) return;

    newSteps[event.stepIndex] = event.choice;

    emit(
      state.copyWith(availableChoices: newAvailable, selectedSteps: newSteps),
    );
  }

  void onUndoStepSelection(
    UndoStepSelection event,
    Emitter<QuestionState> emit,
  ) {
    if (state.isLocked) return;

    final lastIndex = state.selectedSteps.lastIndexWhere((s) => s != null);
    if (lastIndex == -1) return;

    final newSteps = List<Choice?>.from(state.selectedSteps);
    final removed = newSteps[lastIndex];
    if (removed == null) return;

    final newAvailable = List<Choice>.from(state.availableChoices)
      ..add(removed);
    newSteps[lastIndex] = null;

    emit(
      state.copyWith(availableChoices: newAvailable, selectedSteps: newSteps),
    );
  }
  //
  // bool checkAnswerBySortIndex(List<Choice?> selectedSteps) {
  //   final answers = selectedSteps.whereType<Choice>().toList();
  //
  //   for (int i = 0; i < answers.length; i++) {
  //     if (answers[i].sortIndex != i + 1) {
  //       return false;
  //     }
  //   }
  //   return true;
  // }

  bool checkAnswerBySortIndex(List<Choice?> selectedSteps) {
    final answers = selectedSteps.whereType<Choice>().toList();

    answers.sort((a, b) => a.sortIndex.compareTo(b.sortIndex));

    for (int i = 0; i < answers.length; i++) {
      if (answers[i].sortIndex != i + 1) {
        return false;
      }
    }

    return true;
  }

  void onSubmittingOutliningTools(
    SubmitOutliningTool event,
    Emitter<QuestionState> emit,
  ) async {
    if (state.isAnswered) return;
    bool isCorrect = checkAnswerBySortIndex(state.selectedSteps);
    List<Question> updatedWrong = List.from(state.wrongQuestions);
    if (!isCorrect) {
      updatedWrong.add(state.questions[state.currentPage]);
      await audioPlayer.play(AssetSource('audio/false_audio.mp3'));
    } else {
      await audioPlayer.play(AssetSource('audio/true_audio.mp3'));
    }
    final currentQuestion = state.questions[state.currentPage];
    final updatedUserAnswers = List<Map<String, dynamic>>.from(
      state.userAnswers,
    );

    updatedUserAnswers.removeWhere(
      (a) => a['questionId'] == currentQuestion.id,
    );

    updatedUserAnswers.add({
      "questionId": currentQuestion.id,
      "userAnswer": null,
      "userAnswers": state.selectedSteps.map((s) => s?.id).toList(),
    });
    emit(
      state.copyWith(
        isAnswered: true,
        isCorrect: isCorrect,
        isLocked: true,
        wrongQuestions: updatedWrong,
        userAnswers: updatedUserAnswers,
      ),
    );
  }

  void onFetchQuestionDetails(
    FetchQuestionDetails event,
    Emitter<QuestionState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: ''));

    try {
      final response = await authRepo.fetchQuestionDetails(event.questionId);

      if (response.statusCode == 200) {
        final question = QuestionModel.fromJson(response.data);
        emit(state.copyWith(isLoading: false, questionDetails: [question]));
      } else {
        emit(
          state.copyWith(
            isLoading: false,
            error: 'Failed to fetch question: ${response.statusCode}',
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
