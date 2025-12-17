import 'package:equatable/equatable.dart';

import '../../../data/models/Get_levels_model.dart';
import '../../../data/models/score_Review_response.dart';
import '../../../data/models/score_model.dart';
import '../../../data/models/user_lessons.dart';
import '../../../data/models/user_profile.dart';

class MainState extends Equatable {
  final int selectedIndex;
  final String selectedMood;
  final double progress;
  final bool isLoading;
  final String? error;
  final List<GetLevelsModel> levels;
  final UserProfile userProfile;
  final List<UserLesson> lessons;
  final List<int>? lessonTds;
  final String flag;
  final String dialCode;
  final int currentPage;
  final List<ScoreResponse> scores;
  final bool profileLoaded;
  final bool isApiLoading;
  final bool isLevelsApiLoading;
  final bool levelsLoaded;
  int get totalPoints => scores.fold(0, (sum, s) => sum + s.point);
  final List<ScoreReviewResponse> reviewScores;

  MainState({
    this.selectedIndex = 0,
    this.selectedMood = '',
    this.progress = 0.0,
    this.isLoading = false,
    this.error,
    this.levels = const [],
    UserProfile? userProfile,
    this.lessons = const [],
    this.flag = 'assets/flags/ae.png',
    this.dialCode = '+971',
    this.currentPage = 0,
    this.lessonTds,
    this.scores = const [],
    this.profileLoaded = false,
    this.isApiLoading = false,
    this.isLevelsApiLoading = false,
    this.levelsLoaded = false,
    this.reviewScores = const [],
  }) : userProfile =
           userProfile ?? UserProfile.empty(); // القيمة الافتراضية هنا

  MainState copyWith({
    int? selectedIndex,
    String? selectedMood,
    double? progress,
    bool? isLoading,
    String? error,
    List<GetLevelsModel>? levels,
    List<UserLesson>? lessons,
    String? flag,
    String? dialCode,
    int? currentPage,
    UserProfile? userProfile,
    List<int>? lessonTds,
    List<ScoreResponse>? scores,
    bool? profileLoaded,
    bool? isApiLoading,
    bool? isLevelsApiLoading,
    bool? levelsLoaded,
    List<ScoreReviewResponse>? reviewScores,
  }) {
    return MainState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      selectedMood: selectedMood ?? this.selectedMood,
      progress: progress ?? this.progress,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      levels: levels ?? this.levels,
      lessons: lessons ?? this.lessons,
      userProfile: userProfile ?? this.userProfile,
      flag: flag ?? this.flag,
      dialCode: dialCode ?? this.dialCode,
      currentPage: currentPage ?? this.currentPage,
      lessonTds: lessonTds ?? this.lessonTds,
      scores: scores ?? this.scores,
      profileLoaded: profileLoaded ?? this.profileLoaded,
      isApiLoading: isApiLoading ?? this.isApiLoading,
      isLevelsApiLoading: isLevelsApiLoading ?? this.isLevelsApiLoading,
      levelsLoaded: levelsLoaded ?? this.levelsLoaded,
      reviewScores: reviewScores ?? this.reviewScores,
    );
  }

  @override
  List<Object?> get props => [
    selectedIndex,
    selectedMood,
    progress,
    isLoading,
    error,
    levels,
    lessons,
    flag,
    dialCode,
    currentPage,
    lessonTds,
    userProfile,
    scores,
    profileLoaded,
    isApiLoading,
    isLevelsApiLoading,
    levelsLoaded,
    reviewScores,
  ];
}
