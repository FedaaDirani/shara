class UserLesson {
  final int lessonId;
  final String number;
  final String name;
  final String objective;
  final String? iconUrl;
  final int points;
  final bool isCompleted;
  final bool isUnlocked;
  final int score;
  final int completedQuestions;
  final int totalQuestions;

  UserLesson({
    required this.lessonId,
    required this.number,
    required this.name,
    required this.objective,
    this.iconUrl,
    required this.points,
    required this.isCompleted,
    required this.isUnlocked,
    required this.score,
    required this.completedQuestions,
    required this.totalQuestions,
  });

  UserLesson copyWith({
    bool? isCompleted,
    bool? isUnlocked,
    int? score,
    int? completedQuestions,
    int? totalQuestions,
  }) {
    return UserLesson(
      lessonId: lessonId,
      number: number,
      name: name,
      objective: objective,
      iconUrl: iconUrl,
      points: points,
      isCompleted: isCompleted ?? this.isCompleted,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      score: score ?? this.score,
      completedQuestions: completedQuestions ?? this.completedQuestions,
      totalQuestions: totalQuestions ?? this.totalQuestions,
    );
  }

  factory UserLesson.fromJson(Map<String, dynamic> json) {
    return UserLesson(
      lessonId: json['lessonId'] ?? 0,
      number: json['number'] ?? '',
      name: json['name'] ?? '',
      objective: json['objective'] ?? '',
      iconUrl: json['iconUrl'],
      points: json['points'] ?? 0,
      isCompleted: json['isCompleted'] ?? false,
      isUnlocked: json['isUnlocked'] ?? false,
      score: json['score'] ?? 0,
      completedQuestions: json['completedQuestions'] ?? 0,
      totalQuestions: json['totalQuestions'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() => {
    'lessonId': lessonId,
    'number': number,
    'name': name,
    'objective': objective,
    'iconUrl': iconUrl,
    'points': points,
    'isCompleted': isCompleted,
    'isUnlocked': isUnlocked,
    'score': score,
    'completedQuestions': completedQuestions,
    'totalQuestions': totalQuestions,
  };
}
