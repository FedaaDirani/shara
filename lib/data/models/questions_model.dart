import 'dart:convert';

class GetQuestion {
  final String sessionId;
  final List<Question> question;
  GetQuestion({required this.sessionId, required this.question});

  factory GetQuestion.fromJson(Map<String, dynamic> json) {
    return GetQuestion(
      sessionId: json['sessionId'],
      question: (json['questions'] as List)
          .map((q) => Question.fromJson(q))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'sessionId': sessionId,
    'question': question.map((q) => q.toJson()).toList(),
  };
}

class Question {
  final int id;
  final String name;
  final String? explanationAnswer;
  final int typeId;
  final String? typeName;
  final String? mediaUrl;
  final String? mediaType;
  final List<Choice> choices;
  final List<MatchPair> matchPairs;

  Question({
    required this.id,
    required this.name,
    this.explanationAnswer,
    required this.typeId,
    this.typeName,
    this.mediaUrl,
    this.mediaType,
    required this.choices,
    required this.matchPairs,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      name: json['name'],
      explanationAnswer: json['explanationAnswer'],
      typeId: json['typeId'],
      typeName: json['typeName'],
      mediaUrl: json['mediaUrl'],
      mediaType: json['mediaType'],
      choices: (json['choices'] as List)
          .map((c) => Choice.fromJson(c))
          .toList(),
      matchPairs: (json['matchPairs'] as List)
          .map((m) => MatchPair.fromJson(m))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'explanationAnswer': explanationAnswer,
    'typeId': typeId,
    'typeName': typeName,
    'mediaUrl': mediaUrl,
    'mediaType': mediaType,
    'choices': choices.map((c) => c.toJson()).toList(),
    'matchPairs': matchPairs.map((m) => m.toJson()).toList(),
  };

  static List<Question> listFromJson(String jsonStr) {
    final data = json.decode(jsonStr) as List;
    return data.map((q) => Question.fromJson(q)).toList();
  }
}

class Choice {
  final int id;
  final String text;
  final String? mediaUrl;
  final String? mediaType;
  final bool isCorrect;
  final int sortIndex;

  Choice({
    required this.id,
    required this.text,
    this.mediaUrl,
    this.mediaType,
    required this.isCorrect,
    required this.sortIndex,
  });
  factory Choice.empty() => Choice(
    id: -1,
    text: '',
    mediaUrl: null,
    mediaType: null,
    isCorrect: false,
    sortIndex: 0,
  );

  factory Choice.fromJson(Map<String, dynamic> json) {
    return Choice(
      id: json['id'],
      text: json['text'],
      mediaUrl: json['mediaUrl'],
      mediaType: json['mediaType'],
      isCorrect: json['isCorrect'],
      sortIndex: json['sortIndex'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    'mediaUrl': mediaUrl,
    'mediaType': mediaType,
    'isCorrect': isCorrect,
    'sortIndex': sortIndex,
  };
}

class MatchPair {
  final int id;
  final String leftText;
  final String rightText;

  MatchPair({
    required this.id,
    required this.leftText,
    required this.rightText,
  });

  factory MatchPair.fromJson(Map<String, dynamic> json) {
    return MatchPair(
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
