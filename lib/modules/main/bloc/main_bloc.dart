import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shrara_app/data/models/Get_levels_model.dart';
import 'package:shrara_app/data/models/user_profile.dart';
import 'package:shrara_app/data/repositories/auth_repo.dart';
import 'package:shrara_app/modules/main/bloc/main_event.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';

import '../../../core/constants/app_routes.dart';
import '../../../data/models/score_Review_response.dart';
import '../../../data/models/score_model.dart';
import '../../../data/models/user_lessons.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  final AuthRepo authRepo;
  MainBloc(this.authRepo) : super(MainState()) {
    on<TappedItem>(onItemTapped);
    on<LoadLevels>(onLoadLevels);
    on<SelectLevel>(onSelectLevel);
    on<SelectedCountry>(onSelectedCountry);
    on<ChangePage>(onChangePgae);
    on<LoadProfile>(onLoadUserProfile);
    on<UpdateScore>(onUpdateScore);
    on<UpdateReviewScore>(onUpdateReviewScore);
    on<AddUserPoints>(onAddUserPoints);
  }

  void onItemTapped(TappedItem event, Emitter<MainState> emit) {
    emit(state.copyWith(selectedIndex: event.selectedIndex));
  }

  void onLoadLevels(LoadLevels event, Emitter<MainState> emit) async {
    if (state.levelsLoaded) return;
    final cachedLevels = await loadLevelsCache();
    if (cachedLevels != null) {
      emit(state.copyWith(levels: cachedLevels));
    }

    emit(state.copyWith(isLevelsApiLoading: true));

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');
      if (userId == null) {
        emit(state.copyWith(isLevelsApiLoading: false));
        return;
      }

      final response = await authRepo.getLevels(userId);

      if (response.statusCode != 200) {
        loadLevelsCache();
        emit(state.copyWith(isLevelsApiLoading: false));
        return;
      }

      final levels = (response.data as List)
          .map((e) => GetLevelsModel.fromJson(e))
          .toList();

      await saveLevelsCache(levels);

      emit(
        state.copyWith(
          levels: levels,
          isLevelsApiLoading: false,
          levelsLoaded: true,
        ),
      );
    } catch (_) {
      emit(state.copyWith(isLevelsApiLoading: false));
    }
  }

  // void onLoadLevels(LoadLevels event, Emitter<MainState> emit) async {
  //   if (state.levelsLoaded) return;
  //
  //   // 1️⃣ حاول الكاش
  //   final cachedLevels = await loadLevelsCache();
  //   if (cachedLevels != null) {
  //     emit(state.copyWith(levels: cachedLevels, levelsLoaded: true));
  //   }
  //
  //   // 2️⃣ API + Circular
  //   emit(state.copyWith(isLevelsApiLoading: true));
  //
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     final userId = prefs.getString('userId');
  //     if (userId == null) {
  //       emit(state.copyWith(isLevelsApiLoading: false));
  //       return;
  //     }
  //
  //     final response = await authRepo.getLevels(userId);
  //     if (response.statusCode == 200) {
  //       final List<GetLevelsModel> levels = (response.data as List)
  //           .map((e) => GetLevelsModel.fromJson(e))
  //           .toList();
  //
  //       await saveLevelsCache(levels);
  //
  //       emit(
  //         state.copyWith(
  //           levels: levels,
  //           isLevelsApiLoading: false,
  //           levelsLoaded: true,
  //         ),
  //       );
  //     } else {
  //       emit(state.copyWith(isLevelsApiLoading: false));
  //     }
  //   } catch (_) {
  //     emit(state.copyWith(isLevelsApiLoading: false));
  //   }
  // }

  Future<void> saveLessonsProgressCache(
    List<UserLesson> lessons,
    List<ScoreResponse> scores,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    prefs.setString(
      'lessons_cache',
      jsonEncode(lessons.map((e) => e.toJson()).toList()),
    );

    prefs.setString(
      'scores_cache',
      jsonEncode(scores.map((e) => e.toJson()).toList()),
    );
  }

  Future<Map<String, dynamic>?> loadLessonsProgressCache() async {
    final prefs = await SharedPreferences.getInstance();

    final lessonsJson = prefs.getString('lessons_cache');
    final scoresJson = prefs.getString('scores_cache');

    if (lessonsJson == null || scoresJson == null) return null;

    return {
      'lessons': (jsonDecode(lessonsJson) as List)
          .map((e) => UserLesson.fromJson(e))
          .toList(),
      'scores': (jsonDecode(scoresJson) as List)
          .map((e) => ScoreResponse.fromJson(e))
          .toList(),
    };
  }

  void onLoadUserProfile(LoadProfile event, Emitter<MainState> emit) async {
    if (state.profileLoaded) return;

    final cachedProfile = await loadUserProfileCache();
    if (cachedProfile != null) {
      emit(state.copyWith(userProfile: cachedProfile, profileLoaded: true));
    }

    emit(state.copyWith(isApiLoading: true));

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');

      if (userId == null) {
        emit(state.copyWith(isApiLoading: false));
        return;
      }

      final response = await authRepo.getUserProfile(userId);

      if (response.statusCode == 200) {
        final profile = UserProfile.fromJson(response.data);
        await saveUserProfileCache(profile);

        emit(state.copyWith(userProfile: profile, isApiLoading: false));
      } else {
        emit(state.copyWith(isApiLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(isApiLoading: false));
    }
  }

  // void onSelectLevel(SelectLevel event, Emitter<MainState> emit) async {
  //   Get.toNamed(AppRoutes.levelLessonsPage);
  //
  //   // final cache = await loadLessonsProgressCache();
  //   // if (cache != null) {
  //   //   emit(state.copyWith(lessons: cache['lessons'], scores: cache['scores']));
  //   //   return;
  //   // }
  //
  //   emit(state.copyWith(lessons: event.level.userLessons ?? []));
  // }
  void onSelectLevel(SelectLevel event, Emitter<MainState> emit) async {
    Get.toNamed(AppRoutes.levelLessonsPage);

    final cache = await loadLessonsProgressCache();
    if (cache != null) {
      emit(state.copyWith(lessons: cache['lessons'], scores: cache['scores']));
    } else {
      emit(state.copyWith(lessons: event.level.userLessons ?? [], scores: []));
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');
      if (userId == null) return;

      final response = await authRepo.getLevels(userId);
      if (response.statusCode != 200) return;

      final levels = (response.data as List)
          .map((e) => GetLevelsModel.fromJson(e))
          .toList();

      final selectedLevel = levels.firstWhere(
        (l) => l.levelId == event.level.levelId,
      );

      final freshLessons = selectedLevel.userLessons ?? [];

      final mergedLessons = _mergeLessonsWithProgress(
        freshLessons,
        state.lessons,
      );

      emit(state.copyWith(lessons: mergedLessons));

      await saveLessonsProgressCache(mergedLessons, state.scores);
    } catch (_) {}
  }

  List<UserLesson> _mergeLessonsWithProgress(
    List<UserLesson> fresh,
    List<UserLesson> cached,
  ) {
    final List<UserLesson> result = [];

    for (int i = 0; i < fresh.length; i++) {
      final freshLesson = fresh[i];
      final oldLesson = cached.firstWhere(
        (l) => l.lessonId == freshLesson.lessonId,
        orElse: () => freshLesson,
      );

      bool isUnlocked = freshLesson.isUnlocked || oldLesson.isUnlocked;

      if (i > 0 && result[i - 1].isCompleted) {
        isUnlocked = true;
      }

      result.add(
        freshLesson.copyWith(
          isCompleted: oldLesson.isCompleted,
          score: oldLesson.score,
          isUnlocked: isUnlocked,
        ),
      );
    }

    return result;
  }

  void onSelectedCountry(SelectedCountry event, Emitter<MainState> emit) {
    emit(state.copyWith(flag: event.flag, dialCode: event.dialCode));
  }

  void onChangePgae(ChangePage event, Emitter<MainState> emit) {
    emit(state.copyWith(currentPage: event.newPage));
  }

  int levelEarnedPoints(List<ScoreResponse> scores, int levelId) {
    return scores
        .where((s) => s.levelId == levelId)
        .fold(0, (sum, s) => sum + s.point);
  }

  void onUpdateReviewScore(UpdateReviewScore event, Emitter<MainState> emit) {
    final updatedReviews = List<ScoreReviewResponse>.from(state.reviewScores)
      ..add(event.reviewScore);

    emit(state.copyWith(reviewScores: updatedReviews));
  }

  void onAddUserPoints(AddUserPoints event, Emitter<MainState> emit) {
    final currentProfile = state.userProfile;
    if (currentProfile == null) return;

    final updatedProfile = currentProfile.copyWith(
      points: currentProfile.points + event.points,
    );

    emit(state.copyWith(userProfile: updatedProfile));
  }

  void onUpdateScore(UpdateScore event, Emitter<MainState> emit) async {
    final newScore = event.scoreResponse;

    bool found = false;

    final updatedScores = state.scores.map((s) {
      if (s.lessonId == newScore.lessonId) {
        found = true;
        return s.copyWith(
          point: newScore.point,
          score: newScore.score,
          lessonCompleted: newScore.lessonCompleted,
          lessonCompletedQuestions: newScore.lessonCompletedQuestions,
          lessonRequiredQuestions: newScore.lessonRequiredQuestions,
          levelId: newScore.levelId,
        );
      }
      return s;
    }).toList();

    if (!found) {
      updatedScores.add(newScore);
    }

    final updatedLessons = state.lessons.map((lesson) {
      if (lesson.lessonId == event.scoreResponse.lessonId) {
        return lesson.copyWith(
          isCompleted: event.scoreResponse.lessonCompleted,
          score: event.scoreResponse.score,
          completedQuestions: event.scoreResponse.lessonCompletedQuestions,
          totalQuestions: event.scoreResponse.lessonRequiredQuestions,
        );
      }

      if (lesson.lessonId == event.scoreResponse.nextLessonId &&
          event.scoreResponse.nextLessonUnlocked) {
        return lesson.copyWith(isUnlocked: true);
      }

      return lesson;
    }).toList();

    emit(state.copyWith(lessons: updatedLessons, scores: updatedScores));

    await saveLessonsProgressCache(updatedLessons, updatedScores);
  }

  // void onUpdateScore(UpdateScore event, Emitter<MainState> emit) async {
  //   final updatedScores = List<ScoreResponse>.from(state.scores);
  //
  //   final index = updatedScores.indexWhere(
  //     (s) => s.lessonId == event.scoreResponse.lessonId,
  //   );
  //
  //   if (index >= 0) {
  //     updatedScores[index] = event.scoreResponse;
  //   } else {
  //     updatedScores.add(event.scoreResponse);
  //   }
  //
  //   if (event.scoreResponse.lessonCompleted) {
  //     final currentIndex = state.lessons.indexWhere(
  //       (l) => l.lessonId == event.scoreResponse.lessonId,
  //     );
  //
  //     if (currentIndex != -1 && currentIndex + 1 < state.lessons.length) {
  //       final nextLesson = state.lessons[currentIndex + 1];
  //
  //       final exists = updatedScores.any(
  //         (s) => s.lessonId == nextLesson.lessonId,
  //       );
  //
  //       if (!exists) {
  //         updatedScores.add(
  //           ScoreResponse(
  //             point: 0,
  //             score: 0,
  //             streakDaysCount: 0,
  //             longestStreak: 0,
  //             lessonId: nextLesson.lessonId,
  //             lessonCompleted: false,
  //             lessonCompletedQuestions: 0,
  //             lessonRequiredQuestions: nextLesson.totalQuestions ?? 1,
  //             levelId: event.scoreResponse.levelId,
  //             levelCompleted: false,
  //             completedLessonsInLevel: 0,
  //             totalLessonsInLevel: 0,
  //             nextLessonId: null,
  //             nextLessonUnlocked: false,
  //             nextLevelId: 0,
  //             nextLevelUnlocked: false,
  //           ),
  //         );
  //       }
  //     }
  //   }
  //
  //   final updatedLessons = state.lessons.map((lesson) {
  //     if (lesson.lessonId == event.scoreResponse.lessonId) {
  //       return lesson.copyWith(
  //         isCompleted: event.scoreResponse.lessonCompleted,
  //         score: event.scoreResponse.score,
  //         completedQuestions: event.scoreResponse.lessonCompletedQuestions,
  //         totalQuestions: event.scoreResponse.lessonRequiredQuestions,
  //       );
  //     }
  //     return lesson;
  //   }).toList();
  //
  //   emit(state.copyWith(lessons: updatedLessons, scores: updatedScores));
  //
  //   await saveLessonsProgressCache(updatedLessons, updatedScores);
  // }

  void loadSavedScores() async {
    final prefs = await SharedPreferences.getInstance();
    final List<ScoreResponse> savedScores = [];

    if (state.lessons.isEmpty) return;

    for (var lesson in state.lessons) {
      final savedScoreString = prefs.getString('score_${lesson.lessonId}');
      if (savedScoreString != null) {
        savedScores.add(ScoreResponse.fromJson(jsonDecode(savedScoreString)));
      } else {
        savedScores.add(
          ScoreResponse(
            point: 0,
            score: 0,
            streakDaysCount: 0,
            longestStreak: 0,
            lessonId: lesson.lessonId,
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
        );
      }
    }

    emit(state.copyWith(scores: savedScores));
  }

  Future<void> saveUserProfileCache(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('user_profile_cache', jsonEncode(profile.toJson()));
  }

  Future<UserProfile?> loadUserProfileCache() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('user_profile_cache');

    if (jsonString == null) return null;

    return UserProfile.fromJson(jsonDecode(jsonString));
  }

  Future<void> saveLevelsCache(List<GetLevelsModel> levels) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
      'levels_cache',
      jsonEncode(levels.map((e) => e.toJson()).toList()),
    );
  }

  Future<List<GetLevelsModel>?> loadLevelsCache() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('levels_cache');

    if (jsonString == null) return null;

    final List decoded = jsonDecode(jsonString);
    return decoded.map((e) => GetLevelsModel.fromJson(e)).toList();
  }
}
