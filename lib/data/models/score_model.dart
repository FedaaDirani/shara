class ScoreResponse {
  final int score;
  final int streakDaysCount;
  final int longestStreak;
  final int lessonId;
  final int point;
  final bool lessonCompleted;
  final int lessonCompletedQuestions;
  final int lessonRequiredQuestions;
  final int levelId;
  final bool levelCompleted;
  final int completedLessonsInLevel;
  final int totalLessonsInLevel;
  final int? nextLessonId;
  final bool nextLessonUnlocked;
  final int nextLevelId;
  final bool nextLevelUnlocked;

  ScoreResponse({
    required this.score,
    required this.point,
    required this.streakDaysCount,
    required this.longestStreak,
    required this.lessonId,
    required this.lessonCompleted,
    required this.lessonCompletedQuestions,
    required this.lessonRequiredQuestions,
    required this.levelId,
    required this.levelCompleted,
    required this.completedLessonsInLevel,
    required this.totalLessonsInLevel,
    required this.nextLessonId,
    required this.nextLessonUnlocked,
    required this.nextLevelId,
    required this.nextLevelUnlocked,
  });

  factory ScoreResponse.fromJson(Map<String, dynamic> json) {
    return ScoreResponse(
      score: json['score'],
      streakDaysCount: json['streakDaysCount'],
      longestStreak: json['longestStreak'],
      lessonId: json['lessonId'],
      lessonCompleted: json['lessonCompleted'],
      lessonCompletedQuestions: json['lessonCompletedQuestions'],
      lessonRequiredQuestions: json['lessonRequiredQuestions'],
      levelId: json['levelId'],
      levelCompleted: json['levelCompleted'],
      completedLessonsInLevel: json['completedLessonsInLevel'],
      totalLessonsInLevel: json['totalLessonsInLevel'],
      nextLessonId: json['nextLessonId'], // nullable
      nextLessonUnlocked: json['nextLessonUnlocked'],
      nextLevelId: json['nextLevelId'],
      nextLevelUnlocked: json['nextLevelUnlocked'],
      point: json['point'],
    );
  }
  ScoreResponse copyWith({
    int? score,
    int? point,
    int? streakDaysCount,
    int? longestStreak,
    bool? lessonCompleted,
    int? lessonCompletedQuestions,
    int? lessonRequiredQuestions,
    int? levelId,
    bool? levelCompleted,
    int? completedLessonsInLevel,
    int? totalLessonsInLevel,
    int? nextLessonId,
    bool? nextLessonUnlocked,
    int? nextLevelId,
    bool? nextLevelUnlocked,
  }) {
    return ScoreResponse(
      score: score ?? this.score,
      point: point ?? this.point,
      streakDaysCount: streakDaysCount ?? this.streakDaysCount,
      longestStreak: longestStreak ?? this.longestStreak,
      lessonId: lessonId, // ثابت
      lessonCompleted: lessonCompleted ?? this.lessonCompleted,
      lessonCompletedQuestions:
          lessonCompletedQuestions ?? this.lessonCompletedQuestions,
      lessonRequiredQuestions:
          lessonRequiredQuestions ?? this.lessonRequiredQuestions,
      levelId: levelId ?? this.levelId,
      levelCompleted: levelCompleted ?? this.levelCompleted,
      completedLessonsInLevel:
          completedLessonsInLevel ?? this.completedLessonsInLevel,
      totalLessonsInLevel: totalLessonsInLevel ?? this.totalLessonsInLevel,
      nextLessonId: nextLessonId ?? this.nextLessonId,
      nextLessonUnlocked: nextLessonUnlocked ?? this.nextLessonUnlocked,
      nextLevelId: nextLevelId ?? this.nextLevelId,
      nextLevelUnlocked: nextLevelUnlocked ?? this.nextLevelUnlocked,
    );
  }

  Map<String, dynamic> toJson() => {
    'score': score,
    'streakDaysCount': streakDaysCount,
    'longestStreak': longestStreak,
    'lessonId': lessonId,
    'lessonCompleted': lessonCompleted,
    'lessonCompletedQuestions': lessonCompletedQuestions,
    'lessonRequiredQuestions': lessonRequiredQuestions,
    'levelId': levelId,
    'levelCompleted': levelCompleted,
    'completedLessonsInLevel': completedLessonsInLevel,
    'totalLessonsInLevel': totalLessonsInLevel,
    'nextLessonId': nextLessonId,
    'nextLessonUnlocked': nextLessonUnlocked,
    'nextLevelId': nextLevelId,
    'nextLevelUnlocked': nextLevelUnlocked,
    'point': point,
  };
}
