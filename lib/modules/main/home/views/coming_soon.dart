import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/constants/app_string.dart';
import '../../../../core/shared/header_text.dart';
import '../../../../core/shared/subtitle_text.dart';
import '../../../onBoarding/views/widgets/custom_button.dart';
import '../widgets/coming_soon_details.dart';

class ComingSoon extends StatelessWidget {
  const ComingSoon({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    icon: (isArabic ?? false)
                        ? Transform.flip(
                            flipX: true,
                            child: SvgPicture.asset(AppIcons.backArrowIcon),
                          )
                        : SvgPicture.asset(AppIcons.backArrowIcon),
                    onPressed: () {
                      Get.back();
                    },
                  ),
                  SizedBox(height: 36),
                  HeaderText(
                    text: AppString.comingSoon.tr,
                    textColor: AppColors.borderBlueColor,
                  ),
                  SizedBox(height: 8),
                  SubtitleText(
                    subtitle:
                        AppString.wereCraftingTheNextSocialExperienceForyou.tr,
                  ),
                  // SizedBox(height: 90),
                  Spacer(flex: 6),
                  Center(
                    child: ComingSoonDetails(
                      headText: AppString.journalFeature.tr,
                      subtitleText: AppString
                          .yourConsistencyInspiresOtherswellCelebrateThatSoon
                          .tr,
                      head2Text: AppString.writeYour.tr,
                      subtitle2Text: '💡 ${AppString.thoughts.tr}',
                      head3Text: AppString.trackYour.tr,
                      subtitle3Text: '📈 ${AppString.mood.tr}',
                    ),
                  ),
                  Spacer(),
                  CustomButton(
                    textButton: AppString.notifyMeWhenItsLive.tr,
                    onTapButton: () async {
                      // context.read<MainBloc>().add(LoadLevels());
                      // await Get.offAndToNamed(AppRoutes.mainPage);
                    },
                    buttonColor: AppColors.borderBlueColor,
                    textButtonColor: AppColors.whiteColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
