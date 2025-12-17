import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shrara_app/core/constants/app_images.dart';

import '../../core/constants/app_routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    checkUserStatus();
    // final bloc = context.read<MainBloc>();
    // bloc.add(LoadLevels());
    // bloc.add(LoadProfile());
  }

  Future<void> checkUserStatus() async {
    await Future.delayed(const Duration(seconds: 1));
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');

    if (userId != null && userId.isNotEmpty) {
      final userName = prefs.getString('userName');
      print('user Name issss: $userName');
      print('User Id found: $userId');
      Get.offAllNamed(AppRoutes.mainPage);
    } else {
      print('User id is not found');
      Get.offAllNamed(AppRoutes.onBoardingPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(AppImages.splashImage, fit: BoxFit.fill);
  }
}
