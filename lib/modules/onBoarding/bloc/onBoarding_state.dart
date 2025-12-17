import 'package:equatable/equatable.dart';
import 'package:get/get.dart';
import 'package:shrara_app/data/models/Get_goals_model.dart';

class OnBoardingState extends Equatable {
  final String name;
  final bool isButtonEnabled;
  final String selectedGender;
  final String selectedLanguage;
  final DateTime selectedDate;
  final Set<String> selectedGoals;
  final List<GetGoals> goals;
  final String selectedPlan;
  final bool isLoading;
  final String? error;

  OnBoardingState({
    this.name = '',
    this.isButtonEnabled = false,
    this.selectedGender = '',
    this.selectedLanguage = '',
    DateTime? selectedDate,
    this.selectedGoals = const {},
    this.goals = const [],
    this.selectedPlan = '',
    this.isLoading = false,
    this.error,
  }) : selectedDate = selectedDate ?? DateTime.now();

  OnBoardingState copyWith({
    String? name,
    bool? isButtonEnabled,
    String? selectedGender,
    String? selectedLanguage,
    DateTime? selectedDate,
    Set<String>? selectedGoals,
    String? selectedPlan,
    List<GetGoals>? goals,
    bool? isLoading,
    String? error,
  }) {
    return OnBoardingState(
      name: name ?? this.name,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
      selectedGender: selectedGender ?? this.selectedGender,
      selectedLanguage: selectedLanguage ?? Get.locale?.languageCode ?? "ar",
      selectedDate: selectedDate ?? this.selectedDate,
      selectedGoals: selectedGoals ?? this.selectedGoals,
      selectedPlan: selectedPlan ?? this.selectedPlan,
      goals: goals ?? this.goals,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    name,
    isButtonEnabled,
    selectedGender,
    selectedLanguage,
    selectedDate,
    selectedGoals,
    selectedPlan,
    goals,
    isLoading,
    error,
  ];
}
