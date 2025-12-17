import 'package:shrara_app/data/models/user_lessons.dart';

class GetLevelsModel {
  final int levelId;
  final String name;
  final String number;
  final String? description;
  final int totalLessons;
  final int points;
  final int completedLessons;
  final bool isUnlocked;
  final bool isCompleted;
  final String? iconUrl;
  final List<UserLesson>? userLessons;

  GetLevelsModel({
    required this.levelId,
    required this.name,
    required this.number,
    this.description,
    required this.totalLessons,
    required this.points,
    required this.completedLessons,
    required this.isUnlocked,
    required this.isCompleted,
    this.iconUrl,
    required this.userLessons,
  });

  factory GetLevelsModel.fromJson(Map<String, dynamic> json) {
    var lessonsJson = json['userLessons'] as List? ?? [];
    List<UserLesson> lessons = lessonsJson
        .map((e) => UserLesson.fromJson(e))
        .toList();

    return GetLevelsModel(
      levelId: json['levelId'],
      name: json['name'],
      number: json['number'],
      description: json['description'],
      totalLessons: json['totalLessons'],
      points: json['points'],
      completedLessons: json['completedLessons'],
      isUnlocked: json['isUnlocked'],
      isCompleted: json['isCompleted'],
      iconUrl: json['iconUrl'],
      userLessons: lessons,
    );
  }

  Map<String, dynamic> toJson() => {
    'levelId': levelId,
    'name': name,
    'number': number,
    'description': description,
    'totalLessons': totalLessons,
    'points': points,
    'completedLessons': completedLessons,
    'isUnlocked': isUnlocked,
    'isCompleted': isCompleted,
    'iconUrl': iconUrl,
    'userLessons': userLessons!.map((e) => e.toJson()).toList(),
  };
}
