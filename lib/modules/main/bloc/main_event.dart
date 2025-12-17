import 'package:equatable/equatable.dart';
import 'package:shrara_app/data/models/Get_levels_model.dart';
import 'package:shrara_app/data/models/score_model.dart';
import 'package:shrara_app/data/models/user_lessons.dart';

import '../../../data/models/score_Review_response.dart';

abstract class MainEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class TappedItem extends MainEvent {
  final int selectedIndex;
  TappedItem(this.selectedIndex);

  @override
  List<Object?> get props => [selectedIndex];
}

class SelecteddMood extends MainEvent {
  final String selectedMood;
  SelecteddMood(this.selectedMood);

  @override
  List<Object?> get props => [selectedMood];
}

class ProgressValue extends MainEvent {
  final double progress;
  ProgressValue(this.progress);

  @override
  List<Object?> get props => [progress];
}

class LoadLevels extends MainEvent {}

class SelectLevel extends MainEvent {
  final GetLevelsModel level;
  SelectLevel(this.level);
  @override
  // TODO: implement props
  List<Object?> get props => [level];
}

class SelectedCountry extends MainEvent {
  final String flag;
  final String dialCode;
  SelectedCountry(this.flag, this.dialCode);
  @override
  // TODO: implement props
  List<Object?> get props => [flag, dialCode];
}

class ChangePage extends MainEvent {
  final int newPage;
  ChangePage(this.newPage);
  @override
  // TODO: implement props
  List<Object?> get props => [newPage];
}

class LoadProfile extends MainEvent {}

class UpdateScore extends MainEvent {
  final ScoreResponse scoreResponse;
  UpdateScore(this.scoreResponse);
  List<Object?> get props => [scoreResponse];
}

class SaveLevelsToCache extends MainEvent {
  final List<UserLesson> lessons;
  final List<ScoreResponse> scores;

  SaveLevelsToCache(this.lessons, this.scores);
}

class UpdateReviewScore extends MainEvent {
  final ScoreReviewResponse reviewScore;

  UpdateReviewScore(this.reviewScore);
}

class AddUserPoints extends MainEvent {
  final int points;

  AddUserPoints(this.points);
}
