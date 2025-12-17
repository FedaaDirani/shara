import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_event.dart';

import '../../../../core/constants/app_colors.dart';
import '../../bloc/main_state.dart';

class MoodWidget extends StatelessWidget {
  final String value;
  final Moods moods;

  const MoodWidget({super.key, required this.moods, required this.value});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        bool isSelected = state.selectedMood == value;
        return GestureDetector(
          onTap: () {
            context.read<MainBloc>().add(SelecteddMood(value));
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected
                    ? AppColors.enabledButtonColor
                    : AppColors.lightGreyColor,
              ),
              borderRadius: BorderRadius.circular(30),
              color: isSelected
                  ? AppColors.lightBlueColor
                  : AppColors.whiteColor,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(moods.moodIcon, width: 28, height: 28),
                SizedBox(width: 4),
                Text(
                  moods.moodtext,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class Moods {
  String moodIcon;
  String moodtext;
  Moods({required this.moodIcon, required this.moodtext});
}
