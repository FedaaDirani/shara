class ScoreReviewResponse {
  final int score;
  final int streakDaysCount;
  final int longestStreak;
  final int point;

  ScoreReviewResponse({
    required this.score,
    required this.point,
    required this.streakDaysCount,
    required this.longestStreak,
  });

  factory ScoreReviewResponse.fromJson(Map<String, dynamic> json) {
    return ScoreReviewResponse(
      score: json['score'],
      streakDaysCount: json['streakDaysCount'],
      longestStreak: json['longestStreak'],
      point: json['point'],
    );
  }

  Map<String, dynamic> toJson() => {
    'score': score,
    'streakDaysCount': streakDaysCount,
    'longestStreak': longestStreak,
    'point': point,
  };
}
