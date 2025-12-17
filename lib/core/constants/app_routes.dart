import 'package:get/get.dart';
import 'package:shrara_app/modules/main/home/views/coming_soon.dart';
import 'package:shrara_app/modules/main/home/views/home_page_not_signedIn.dart';
import 'package:shrara_app/modules/main/levels/view/levels_page.dart';
import 'package:shrara_app/modules/main/main_page.dart';
import 'package:shrara_app/modules/onBoarding/views/Step4_goals.dart';
import 'package:shrara_app/modules/onBoarding/views/confirmation_screen.dart';
import 'package:shrara_app/modules/onBoarding/views/on_boarding_screen.dart';
import 'package:shrara_app/modules/onBoarding/views/step1_enter_name.dart';
import 'package:shrara_app/modules/onBoarding/views/step2_gender.dart';
import 'package:shrara_app/modules/onBoarding/views/step3_birthday.dart';
import 'package:shrara_app/modules/onBoarding/views/step5_choose_plan.dart';
import 'package:shrara_app/modules/onBoarding/views/success_screen.dart';
import 'package:shrara_app/modules/questions/view/choose_question_page.dart';
import 'package:shrara_app/modules/questions/view/off_track_screen.dart';
import 'package:shrara_app/modules/questions/view/sucess_screen.dart';
import 'package:shrara_app/modules/sign_in/view/sign_in_screen.dart';
import 'package:shrara_app/modules/splash/splash_page.dart';

import '../../data/models/score_Review_response.dart';
import '../../data/models/score_model.dart';
import '../../modules/main/bloc/main_bloc.dart';
import '../../modules/main/home/views/home_page.dart';
import '../../modules/main/levels/view/level_lessons.dart';
import '../../modules/notification/notifications.dart';

class AppRoutes {
  static const step1EnterName = '/Step1EnterName';
  static const step2Gender = '/Step2Gender';
  static const step3Birthday = '/Step3Birthday';
  static const step4Goals = '/Step4Goals';
  static const step5ChoosePlan = '/Step5ChoosePlan';
  static const confirmationScreen = '/ConfirmationScreen';
  static const successScreen = '/SuccessScreen';
  static const homePageNotSignedIn = '/HomePageNotSignedIn';
  static const homePage = '/HomePage';
  static const mainPage = '/MainPage';
  static const levelsPage = '/LevelsPage';
  static const levelLessonsPage = '/LevelsLessonsPage';
  static const splashPage = '/SplashPage';
  static const chooseQuestionPage = '/ChooseQuestionPage';
  static const highlitedQuestionPage = '/HighlitedQuestionPage';
  static const questionSuccessPage = '/QuestionSuccessPage';
  static const offTrackPage = '/OffTrackPage';
  static const signInPage = '/SignInPage';
  static const onBoardingPage = '/OnBoardingPage';
  static const comingSoonPage = '/ComingSoonPage';
  static const notificationPage = '/NotificationPage';

  static final routes = [
    GetPage(name: step1EnterName, page: () => Step1EnterName()),
    GetPage(name: step2Gender, page: () => Step2Gender()),
    GetPage(name: step3Birthday, page: () => Step3Birthday()),
    GetPage(name: step4Goals, page: () => Step4Goals()),
    GetPage(name: step5ChoosePlan, page: () => Step5ChoosePlan()),
    GetPage(name: confirmationScreen, page: () => ConfirmationScreen()),
    GetPage(name: successScreen, page: () => SuccessScreen()),
    GetPage(
      name: homePageNotSignedIn,
      page: () => HomePageNotSignedin(
        userProfile: Get.find<MainBloc>().state.userProfile,
      ),
    ),
    GetPage(
      name: homePage,
      page: () => HomePage(
        // userProfile: Get.find<MainBloc>().state.userProfile
      ),
    ),
    GetPage(name: mainPage, page: () => MainPage()),
    GetPage(name: levelsPage, page: () => LevelsPage()),
    GetPage(
      name: levelLessonsPage,
      page: () {
        return LevelLessons();
      },
    ),
    GetPage(name: splashPage, page: () => SplashPage()),
    GetPage(
      name: chooseQuestionPage,
      page: () {
        final args = Get.arguments as Map<String, dynamic>? ?? {};
        final lessonId = args['lessonId'] ?? 0;
        return ChooseQuestionPage(lessonId: lessonId);
      },
    ),
    // GetPage(name: highlitedQuestionPage, page: () => HighlitedQuestionPage()),
    GetPage(
      name: AppRoutes.questionSuccessPage,
      page: () {
        final args = Get.arguments as Map<String, dynamic>? ?? {};
        return QuestionSucessScreen(
          isReview: args['isReview'] ?? false,
          score: args['scoreResponse'] as ScoreResponse?,
          scoreReviewResponse: args['scoreReview'] as ScoreReviewResponse?,
        );
      },
    ),

    GetPage(
      name: AppRoutes.offTrackPage,
      page: () {
        final args = Get.arguments as Map<String, dynamic>? ?? {};
        return OffTrackScreen(
          isReview: args['isReview'] ?? false,
          score: args['scoreResponse'] as ScoreResponse,
          reviewScore: args['scoreReview'] as ScoreReviewResponse?,
        );
      },
    ),

    GetPage(
      name: offTrackPage,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;

        return OffTrackScreen(
          isReview: args['isReview'] ?? false,
          score: args['scoreResponse'],
          reviewScore: args['scoreReview'],
        );
      },
    ),
    GetPage(name: signInPage, page: () => SignInScreen()),
    GetPage(name: onBoardingPage, page: () => OnBoardingScreen()),
    GetPage(name: comingSoonPage, page: () => ComingSoon()),
    GetPage(name: notificationPage, page: () => Notifications()),
  ];
}
