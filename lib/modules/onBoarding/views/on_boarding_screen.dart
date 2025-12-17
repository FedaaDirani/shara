import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_bloc.dart';
import 'package:shrara_app/modules/onBoarding/bloc/onBoarding_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_language_selection.dart';
import 'package:sizer/sizer.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_string.dart';
import '../../../core/shared/header_text.dart';
import '../../../core/shared/subtitle_text.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  List<String> images = [
    AppImages.onBoarding1Image,
    AppImages.onBoarding2Image,
    AppImages.onBoarding3Image,
  ];

  int currentPage = 0;

  final gradient = const LinearGradient(
    colors: [
      Color(0xFFA87FF3),
      Color(0xFF4A90E2),
      Color(0xFFF76C6C),
      Color(0xFFF5A623),
    ],
  );

  @override
  void initState() {
    super.initState();

    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (currentPage < 2) {
        currentPage++;
      } else {
        currentPage = 0;
      }

      _pageController.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.backgroundImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: BlocBuilder<OnBoardingBloc, OnBoardingState>(
                builder: (context, state) {
                  String currentLang =
                      state.selectedLanguage ??
                      Get.locale?.languageCode ??
                      "ar";

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                builder: (context) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Align(
                                          alignment: Alignment.center,
                                          child: Container(
                                            width: 36,
                                            height: 5,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: AppColors.hintTextColor,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        SubtitleText(
                                          subtitle:
                                              AppString.chooseYourLanguage.tr,
                                        ),
                                        SizedBox(height: 16),
                                        CustomLanguageSelection(
                                          value: 'en',
                                          label: 'English',
                                          icon: 'assets/flags/us.png',
                                        ),
                                        CustomLanguageSelection(
                                          value: 'ar',
                                          label: 'العربية',
                                          icon: 'assets/flags/ae.png',
                                        ),
                                        SizedBox(height: 20),
                                        CustomButton(
                                          onTapButton: () {
                                            Get.back();
                                          },
                                          textButton: AppString.submit.tr,
                                          buttonColor:
                                              AppColors.enabledButtonColor,
                                          textButtonColor: AppColors.whiteColor,
                                        ),
                                        SizedBox(height: 20),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage(
                                    currentLang == "ar"
                                        ? "assets/flags/ae.png"
                                        : "assets/flags/us.png",
                                    package: 'fl_country_code_picker',
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 36),
                      HeaderText(
                        text: AppString.yourConfidenceJourney.tr,
                        textColor: AppColors.borderBlueColor,
                      ),
                      SizedBox(height: 8),
                      SubtitleText(
                        subtitle: AppString
                            .getReadyToShineMakeFriendsAndReachYourGoalsWithEase
                            .tr,
                      ),

                      SizedBox(height: 20),

                      Expanded(
                        child: Center(
                          child: SizedBox(
                            height: 287,
                            child: PageView.builder(
                              controller: _pageController,
                              itemCount: 3,
                              itemBuilder: (context, index) {
                                final image = images[index];
                                return Center(
                                  child: AnimatedContainer(
                                    duration: Duration(milliseconds: 2000),
                                    height: 287,
                                    width: 215,
                                    padding: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(90),
                                      gradient: gradient,
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(86),
                                        image: DecorationImage(
                                          image: AssetImage(image),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 2.h),
                      CustomButton(
                        textButton: AppString.startMyJourney.tr,
                        onTapButton: () {
                          Get.offAndToNamed(AppRoutes.step1EnterName);
                        },
                        buttonColor: AppColors.borderBlueColor,
                        textButtonColor: AppColors.whiteColor,
                      ),
                      SizedBox(height: 10),
                      CustomButton(
                        textButton: AppString.alreadyAnExistingUser.tr,
                        onTapButton: () {
                          Get.toNamed(AppRoutes.signInPage);
                        },
                        buttonColor: Colors.transparent,
                        textButtonColor: AppColors.borderBlueColor,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
