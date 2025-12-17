import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/core/constants/app_string.dart';

class ChallengesList extends StatefulWidget {
  @override
  _ChallengesListState createState() => _ChallengesListState();
}

class _ChallengesListState extends State<ChallengesList> {
  int currentPage = 0;

  final PageController _pageController = PageController(viewportFraction: 0.85);

  final List<Map<String, dynamic>> challenges = [
    {
      'title': AppString.emotionalAwareness.tr,
      'description': AppString
          .spendafewquietminuteseachdaysimplynoticinghowyoutrulyfeelLetyourselfsitwiththoseemotionseventhemessyonesandseewhattheyretryingtotellyou
          .tr,
      'color': AppColors.lightBlueColor,
    },
    {
      'title': AppString.mindfulBreathing.tr,
      'description': AppString
          .practiceDeepBreathingExercisesToCalmYourMindAndReduceStressFocusOnYourBreathAndLetGoOfDistractingThoughts
          .tr,
      'color': AppColors.pinkColor,
    },
    {
      'title': AppString.gratitudeJournal.tr,
      'description': AppString
          .writeDownThreeThingsYoureGratefulForEachDayThisPracticeCanHelpShiftYourFocusToPositiveAspectsOfYourLife,
      'color': AppColors.enabledButtonColor,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            // height: MediaQuery.of(context).size.height * 0.55,
            // width: MediaQuery.of(context).size.width * 0.6,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (challenges.length > 2)
                  Transform.translate(
                    offset: Offset(10, 0),
                    child: Transform.scale(
                      scale: MediaQuery.of(context).size.aspectRatio * 2.5,
                      child: Opacity(
                        opacity: 0.7,
                        child: buildChallengeCard(
                          challenges[(currentPage + 2) % challenges.length],
                          () {
                            setState(() {
                              currentPage =
                                  (currentPage + 2) % challenges.length;
                            });
                          },
                          isActive: false,
                        ),
                      ),
                    ),
                  ),

                Transform.translate(
                  offset: Offset(-5, 0),
                  child: Transform.scale(
                    scale: MediaQuery.of(context).size.aspectRatio * 2.5,
                    child: Opacity(
                      opacity: 0.8,
                      child: buildChallengeCard(
                        challenges[(currentPage + 1) % challenges.length],
                        () {
                          setState(() {
                            currentPage = (currentPage + 1) % challenges.length;
                          });
                        },
                        isActive: false,
                      ),
                    ),
                  ),
                ),

                Transform.translate(
                  offset: Offset(-10, 0),
                  child: Transform.scale(
                    scale: MediaQuery.of(context).size.aspectRatio * 2.28,

                    child: buildChallengeCard(challenges[currentPage], () {
                      setState(() {
                        if (currentPage == challenges.length - 1) {
                          currentPage = 0;
                        } else {
                          currentPage++;
                        }
                      });
                    }, isActive: true),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 30),

          SizedBox(
            height: 80,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 6,
                  children: List.generate(challenges.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          currentPage = index;
                        });
                      },
                      child: Container(
                        width: currentPage == index ? 12 : 10,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,

                          color: currentPage == index
                              ? AppColors.enabledButtonColor
                              : AppColors.lightGreyColor,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildChallengeCard(
    Map<String, dynamic> challenge,
    void Function() onTap, {
    bool isActive = true,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // width: MediaQuery.of(context).size.width * 0.8,
        // height: MediaQuery.of(context).size.height * 0.9,
        padding: EdgeInsets.symmetric(horizontal: 16),
        margin: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: challenge['color'],
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(34),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(AppImages.challengesImage),
                    SizedBox(height: 12),
                    Text(
                      challenge['title'],
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor,
                      ),
                    ),
                    SizedBox(height: 15),
                    SizedBox(
                      height: 140,
                      child: Text(
                        challenge['description'],
                        style: TextStyle(
                          color: AppColors.titleTextColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          height: 1.6,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    if (isActive)
                      Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(34),
                            color: AppColors.enabledButtonColor,
                          ),
                          child: InkWell(
                            onTap: () {},

                            child: Text(
                              AppString.startNow.tr,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (!isActive) Container(color: challenge['color']),
            ],
          ),
        ),
      ),
    );
  }
}
