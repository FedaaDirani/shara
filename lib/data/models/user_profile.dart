class UserProfile {
  final int levelsUnlocked;
  final int points;
  final int challenges;
  final List<WeeklyStreak> weeklyStreak;

  UserProfile({
    required this.levelsUnlocked,
    required this.points,
    required this.challenges,
    required this.weeklyStreak,
  });

  factory UserProfile.empty() {
    return UserProfile(
      levelsUnlocked: 0,
      points: 0,
      challenges: 0,
      weeklyStreak: List.generate(
        7,
        (index) => WeeklyStreak(day: '', played: false),
      ),
    );
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      levelsUnlocked: json['countLevelsUnlocked'] ?? 0,
      points: json['points'] ?? 0,
      challenges: json['challenges'] ?? 0,
      weeklyStreak:
          (json['weeklyStreak'] as List<dynamic>?)
              ?.map((e) => WeeklyStreak.fromJson(e))
              .toList() ??
          [],
    );
  }

  UserProfile copyWith({
    int? levelsUnlocked,
    int? points,
    int? challenges,
    List<WeeklyStreak>? weeklyStreak,
  }) {
    return UserProfile(
      levelsUnlocked: levelsUnlocked ?? this.levelsUnlocked,
      points: points ?? this.points,
      challenges: challenges ?? this.challenges,
      weeklyStreak: weeklyStreak ?? this.weeklyStreak,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'countLevelsUnlocked': levelsUnlocked,
      'points': points,
      'challenges': challenges,
      'weeklyStreak': weeklyStreak.map((e) => e.toJson()).toList(),
    };
  }
}

class WeeklyStreak {
  final String day;
  final bool played;

  WeeklyStreak({required this.day, required this.played});

  factory WeeklyStreak.fromJson(Map<String, dynamic> json) {
    return WeeklyStreak(
      day: json['day'] ?? "",
      played: json['played'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {'day': day, 'played': played};
  }
}
