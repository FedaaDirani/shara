class QuestionModel {
  final int id;
  final String name;
  final String? explanationAnswer;
  final int weight;
  final int lessonId;
  final String lessonName;
  final int levelId;
  final String levelName;
  final int typeId;
  final String typeName;
  final int goalId;
  final String goalName;
  final int sortIndex;
  final bool focus;
  final bool active;
  final String? imageUrl;
  final String? videoUrl;
  final String? audioUrl;
  final List<ChoiceModel> choices;
  final List<MatchPairModel> pairs;

  QuestionModel({
    required this.id,
    required this.name,
    required this.explanationAnswer,
    required this.weight,
    required this.lessonId,
    required this.lessonName,
    required this.levelId,
    required this.levelName,
    required this.typeId,
    required this.typeName,
    required this.goalId,
    required this.goalName,
    required this.sortIndex,
    required this.focus,
    required this.active,
    required this.imageUrl,
    required this.videoUrl,
    required this.audioUrl,
    required this.choices,
    required this.pairs,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json["id"],
      name: json["name"],
      explanationAnswer: json["explanationAnswer"],
      weight: json["weight"],
      lessonId: json["lessonId"],
      lessonName: json["lessonName"],
      levelId: json["levelId"],
      levelName: json["levelName"],
      typeId: json["typeId"],
      typeName: json["typeName"],
      goalId: json["goalId"],
      goalName: json["goalName"],
      sortIndex: json["sortIndex"],
      focus: json["focus"],
      active: json["active"],
      imageUrl: json["imageUrl"],
      videoUrl: json["videoUrl"],
      audioUrl: json["audioUrl"],
      choices: (json["choices"] as List)
          .map((c) => ChoiceModel.fromJson(c))
          .toList(),
      pairs: (json["pairs"] as List)
          .map((c) => MatchPairModel.fromJson(c))
          .toList(),
    );
  }
}

class ChoiceModel {
  final int id;
  final String text;
  final String? mediaUrl;
  final String? mediaType;
  final bool isCorrect;
  final int sortIndex;

  ChoiceModel({
    required this.id,
    required this.text,
    required this.mediaUrl,
    required this.mediaType,
    required this.isCorrect,
    required this.sortIndex,
  });

  factory ChoiceModel.fromJson(Map<String, dynamic> json) {
    return ChoiceModel(
      id: json["id"],
      text: json["text"],
      mediaUrl: json["mediaUrl"],
      mediaType: json["mediaType"],
      isCorrect: json["isCorrect"],
      sortIndex: json["sortIndex"],
    );
  }
}

class MatchPairModel {
  final int id;
  final String leftText;
  final String rightText;

  MatchPairModel({
    required this.id,
    required this.leftText,
    required this.rightText,
  });

  factory MatchPairModel.fromJson(Map<String, dynamic> json) {
    return MatchPairModel(
      id: json['id'],
      leftText: json['leftText'],
      rightText: json['rightText'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'leftText': leftText,
    'rightText': rightText,
  };
}
