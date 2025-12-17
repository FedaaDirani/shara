import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/data/models/Get_goals_model.dart';
import 'package:shrara_app/data/repositories/auth_repo.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_event.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';

class OnBoardingBloc extends Bloc<OnBoardingEvent, OnBoardingState> {
  final AuthRepo authRepo;
  OnBoardingBloc(this.authRepo) : super(OnBoardingState()) {
    on<NameChanged>(onNameChangedd);
    on<GenderSelected>(onGenderSelected);
    on<LanguageSelected>(onLanguageSelected);
    on<DateSelected>(onDateSelected);
    on<GoalToggled>(onGoalsSelected);
    on<PlanSelected>(onPlanSelected);
    on<LoadGoals>(onLoadGoals);
    on<SubmitRegistration>(onSubmitRegistration);
    on<LoadSavedUser>(onLoadSavedUser);
  }

  void onNameChangedd(NameChanged event, Emitter<OnBoardingState> emit) {
    final isButtonEnabled = event.name.isNotEmpty;
    emit(state.copyWith(name: event.name, isButtonEnabled: isButtonEnabled));
  }

  void onGenderSelected(GenderSelected event, Emitter<OnBoardingState> emit) {
    final isButtonEnabled = event.gender.isNotEmpty;
    emit(
      state.copyWith(
        selectedGender: event.gender,
        isButtonEnabled: isButtonEnabled,
      ),
    );
  }

  void onLanguageSelected(
    LanguageSelected event,
    Emitter<OnBoardingState> emit,
  ) {
    // final isButtonEnabled = event.language.isNotEmpty;
    emit(
      state.copyWith(
        selectedLanguage: event.language,
        // isButtonEnabled: isButtonEnabled,
      ),
    );
    if (event.language == 'ar') {
      Get.updateLocale(const Locale('ar', 'AE'));
    } else {
      Get.updateLocale(const Locale('en', 'US'));
    }
  }

  void onDateSelected(DateSelected event, Emitter<OnBoardingState> emit) {
    emit(state.copyWith(selectedDate: event.date));
  }

  void onGoalsSelected(GoalToggled event, Emitter<OnBoardingState> emit) {
    final isButtonEnabled = event.goal.isNotEmpty;
    final updatedGoals = Set<String>.from(state.selectedGoals);
    if (updatedGoals.contains(event.goal)) {
      updatedGoals.remove(event.goal);
    } else {
      updatedGoals.add(event.goal);
    }
    emit(
      state.copyWith(
        selectedGoals: updatedGoals,
        isButtonEnabled: isButtonEnabled,
      ),
    );
  }

  Future<void> onLoadGoals(
    LoadGoals event,
    Emitter<OnBoardingState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      final response = await authRepo.getGoals();
      if (response.statusCode == 200) {
        final List data = response.data;
        final goals = data.map((e) => GetGoals.fromJson(e)).toList();
        emit(state.copyWith(goals: goals, isLoading: false));
      } else {
        emit(state.copyWith(isLoading: false, error: 'Failed to load goals'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Map<String, dynamic> buildRegisterRequest(OnBoardingState state) {
    int genderId;

    switch (state.selectedGender.toLowerCase()) {
      case 'male':
        genderId = 1;
        break;
      case 'female':
        genderId = 2;
        break;
      default:
        genderId = 0;
    }

    final formattedDate = state.selectedDate.toIso8601String().split('T')[0];

    final goalIds = state.selectedGoals.map((name) {
      final goal = state.goals.firstWhere(
        (g) => g.name == name,
        orElse: () => GetGoals(id: 0, name: '', sortIndex: 0),
      );
      return goal.id;
    }).toList();

    print('formatted date: $formattedDate');
    print('gender id: $genderId');
    print('goals: $goalIds');

    return {
      "fullName": state.name.trim(),
      "gender": genderId,
      "birthDate": formattedDate,
      "nativeLanguageId": 1,
      "learningLanguageId": 2,
      "goalIds": goalIds,
    };
  }

  Future<void> onSubmitRegistration(
    SubmitRegistration event,
    Emitter<OnBoardingState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      final requestBody = buildRegisterRequest(state);
      print('request body: $requestBody');
      final response = await authRepo.register(requestBody);
      print('Response status: ${response.statusCode}');
      print('Response data: ${response.data}');
      if (response.statusCode == 200) {
        final data = response.data;
        final userId = data['user']['id'];
        if (userId != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('userId', userId);
          await prefs.setString('userName', state.name.trim());
          print('user Id: $userId');
        }
        Get.offAllNamed(AppRoutes.successScreen);
        emit(state.copyWith(isLoading: false));
      } else {
        emit(state.copyWith(isLoading: false, error: 'Faild to register'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
      print('errorrrr: $e');
    }
  }

  Future<void> onLoadSavedUser(
    LoadSavedUser event,
    Emitter<OnBoardingState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('userName') ?? '';
    emit(state.copyWith(name: name));
  }

  void onPlanSelected(PlanSelected event, Emitter<OnBoardingState> emit) {
    final isButtonEnabled = event.plan.isNotEmpty;
    emit(
      state.copyWith(
        selectedPlan: event.plan,
        isButtonEnabled: isButtonEnabled,
      ),
    );
  }
}
