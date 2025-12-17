import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shrara_app/core/constants/app_config.dart';
import 'package:shrara_app/data/repositories/auth_repo.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_event.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/questions/bloc/question_bloc.dart';
import 'package:sizer/sizer.dart';

import 'core/constants/app_client.dart';
import 'core/constants/app_routes.dart';
import 'core/shared/audio_controller.dart';
import 'firebase_options.dart';
import 'localization/translations.dart';
import 'modules/onBoarding/bloc/onBoarding_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance();
  await AudioController.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final apiclient = ApiClient(baseUrl: AppConfig.BASE_URL);
  final authRepo = AuthRepo(apiclient);

  runApp(
    MultiRepositoryProvider(
      providers: [RepositoryProvider.value(value: authRepo)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, screenType) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => OnBoardingBloc(context.read<AuthRepo>())
                ..add(LoadGoals())
                ..add(LoadSavedUser()),
            ),
            BlocProvider(
              create: (context) => MainBloc(context.read<AuthRepo>())
                ..add(LoadLevels())
                ..add(LoadProfile()),
            ),
            BlocProvider(
              create: (context) => QuestionBloc(context.read<AuthRepo>()),
            ),
          ],
          child: GetMaterialApp(
            debugShowCheckedModeBanner: false,
            translations: Translation(),
            fallbackLocale: Locale('ar'),
            getPages: AppRoutes.routes,
            locale: Get.deviceLocale,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en'), Locale('ar')],
            initialRoute: AppRoutes.splashPage,
            // initialRoute: AppRoutes.signInPage,
          ),
        );
      },
    );
  }
}
