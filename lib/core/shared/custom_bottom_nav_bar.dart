import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_event.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';

class CustomBottomNavBar extends StatelessWidget {
  CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        width: double.infinity,
        height: 73,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: AppColors.whiteColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildNavItem(AppIcons.homeIcon, 0, AppString.home.tr),
            buildNavItem(AppIcons.levelsIcon, 1, AppString.levels.tr),
            buildNavItem(AppIcons.hubIcon, 2, AppString.hub.tr),
            buildNavItem(AppIcons.chatCircleIcon, 3, AppString.jenny.tr),
          ],
        ),
      ),
    );
  }

  Widget buildNavItem(String icon, int index, String label) {
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        final isSelected = index == state.selectedIndex;
        return GestureDetector(
          onTap: () => context.read<MainBloc>().add(TappedItem(index)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SvgPicture.asset(
                  icon,
                  colorFilter: ColorFilter.mode(
                    isSelected
                        ? AppColors.enabledButtonColor
                        : AppColors.secondaryTextColor,
                    BlendMode.srcIn,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.enabledButtonColor
                        : AppColors.secondaryTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
