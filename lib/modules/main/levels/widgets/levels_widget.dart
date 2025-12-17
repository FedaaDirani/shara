import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_config.dart';
import 'package:shrara_app/core/constants/app_icons.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/data/models/Get_levels_model.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_event.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/constants/app_images.dart';

class LevelsWidget extends StatelessWidget {
  final GetLevelsModel level;
  LevelsWidget({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: GestureDetector(
            onTap: () {
              level.isUnlocked
                  ? context.read<MainBloc>().add(SelectLevel(level))
                  : () {};
            },
            child: Container(
              height: 80,
              margin: const EdgeInsets.only(bottom: 50),
              child: Row(
                children: [
                  Container(
                    width: 75,
                    // constraints: BoxConstraints(maxHeight: 80),
                    padding: const EdgeInsets.all(8),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: level.isUnlocked
                          ? AppColors.whiteColor
                          : AppColors.lightGreyColor,
                      border: Border.all(
                        color: AppColors.lightGreyColor,
                        width: 1,
                      ),
                    ),

                    child: Image.network(
                      '${AppConfig.IMAGE_BASE_URL}${level.iconUrl}',
                      height: 120,
                      width: 120,
                      fit: BoxFit.contain,
                      color: level.isUnlocked ? null : AppColors.lightGreyColor,
                      colorBlendMode: BlendMode.color,
                      errorBuilder: (_, __, ___) =>
                          Image.asset(AppImages.startImage, height: 55),
                    ),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          if (!level.isUnlocked)
                            Padding(
                              padding: const EdgeInsets.only(right: 3),
                              child: SvgPicture.asset(AppIcons.lockIcon),
                            ),
                          Text(
                            level.number,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.greyTextColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 66.w,

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                level.name,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.titleTextColor,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                            level.isCompleted
                                ? Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 11,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.lightGreenColor,
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 13,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColors.greenColor,
                                            border: Border.all(
                                              color: AppColors.whiteColor,
                                              width: 2,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.check_outlined,
                                            size: 10,
                                            color: AppColors.whiteColor,
                                          ),
                                        ),
                                        SizedBox(width: 3),
                                        Text(
                                          "Completed",
                                          style: TextStyle(
                                            color: AppColors.greenColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : isArabic
                                ? Transform.flip(
                                    flipX: true,
                                    child: SvgPicture.asset(
                                      AppIcons.nextArrowIcon,
                                    ),
                                  )
                                : SvgPicture.asset(AppIcons.nextArrowIcon),
                          ],
                        ),
                      ),

                      level.isUnlocked
                          ? Text(
                              '${level.completedLessons} ${AppString.outOf.tr} ${level.totalLessons} ${AppString.lessons.tr}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondaryTextColor,
                              ),
                            )
                          : Text(
                              '${level.totalLessons} ${AppString.lessons.tr}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondaryTextColor,
                              ),
                            ),
                    ],
                  ),

                  // Spacer(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class LevelData {
  final String name;
  final String title;
  final String subtitle;
  final bool isUnlocked;
  final bool isCompleted;
  final String icon;
  final String greyicon;

  LevelData(
    this.name,
    this.title,
    this.subtitle,
    this.isUnlocked,
    this.isCompleted,
    this.icon,
    this.greyicon,
  );
}
