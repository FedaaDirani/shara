import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/header_text.dart';
import 'package:shrara_app/core/shared/onBoarding_appBar.dart';
import 'package:shrara_app/core/shared/subtitle_text.dart';

import '../../core/constants/app_images.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return Scaffold(
      appBar: onBoardingAppBar(title: SizedBox(), isArabic: isArabic),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(AppImages.notifiImage),
            SizedBox(height: 12),
            HeaderText(text: AppString.noNotifications.tr, fontSize: 20),
            SubtitleText(
              subtitle: AppString.youdonthaveanynotificationsyet.tr,
              fontSize: 14,
            ),
          ],
        ),
      ),
    );
  }
}
