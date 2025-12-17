import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';

import '../../../../core/constants/app_colors.dart';
import '../widgets/curved_line_painter.dart';
import '../widgets/head_section.dart';
import '../widgets/levels_widget.dart';

class LevelsPage extends StatefulWidget {
  LevelsPage({Key? key}) : super(key: key);

  @override
  State<LevelsPage> createState() => _LevelsPageState();
}

class _LevelsPageState extends State<LevelsPage> {
  // @override
  // void initState() {
  //   super.initState();
  //   context.read<MainBloc>().add(LoadLevels());
  // }

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        final completedIndex = state.levels.lastIndexWhere(
          (l) => l.isCompleted,
        );
        final inProgressIndex = state.levels.indexWhere(
          (l) => l.isUnlocked && !l.isCompleted,
        );

        final iconCenterYs = List.generate(
          state.levels.length,
          (i) => 60.0 + (i * 140.0),
        );
        final double iconCenterX = 30.0;
        return Scaffold(
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: SafeArea(
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        HeadSection(),
                        Stack(
                          children: [
                            Positioned.fill(
                              child: CustomPaint(
                                painter: SingleCurvedLinePainter(
                                  iconCenterYs: iconCenterYs,
                                  iconCenterX: isArabic
                                      ? MediaQuery.of(context).size.width *
                                                0.9 -
                                            iconCenterX
                                      : iconCenterX,
                                  completedIndex: completedIndex,
                                  inProgressIndex: inProgressIndex,
                                  baseColor: AppColors.lightGreyColor,
                                  progressColor: AppColors.enabledButtonColor,
                                ),
                              ),
                            ),
                            SingleChildScrollView(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Column(
                                children: List.generate(state.levels.length, (
                                  index,
                                ) {
                                  final level = state.levels[index];
                                  return LevelsWidget(level: level);
                                }),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (state.isLevelsApiLoading)
                const Positioned(
                  top: 12,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
