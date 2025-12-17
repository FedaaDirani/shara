import 'package:equatable/equatable.dart';

abstract class OnBoardingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class NameChanged extends OnBoardingEvent {
  final String name;
  NameChanged(this.name);

  @override
  List<Object?> get props => [name];
}

class GenderSelected extends OnBoardingEvent {
  final String gender;
  GenderSelected(this.gender);

  @override
  List<Object?> get props => [gender];
}

class LanguageSelected extends OnBoardingEvent {
  final String language;
  LanguageSelected(this.language);

  @override
  List<Object?> get props => [language];
}

class DateSelected extends OnBoardingEvent {
  final DateTime date;
  DateSelected(this.date);

  @override
  List<Object?> get props => [date];
}

class GoalToggled extends OnBoardingEvent {
  final String goal;
  GoalToggled(this.goal);

  @override
  List<Object?> get props => [goal];
}

class LoadGoals extends OnBoardingEvent {}

class PlanSelected extends OnBoardingEvent {
  final String plan;
  PlanSelected(this.plan);

  @override
  List<Object?> get props => [plan];
}

class SubmitRegistration extends OnBoardingEvent {}

class LoadSavedUser extends OnBoardingEvent {}
