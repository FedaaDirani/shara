import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';

import '../../core/shared/custom_bottom_nav_bar.dart';
import '../jenny/view/jenny_page.dart';
import 'home/views/home_page.dart';
import 'levels/view/levels_page.dart';

class MainPage extends StatefulWidget {
  MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        final List<Widget> pages = [
          HomePage(
            // userProfile: state.userProfile
          ),
          LevelsPage(),
          JennyPage(),
          JennyPage(),
        ];
        return Scaffold(
          bottomNavigationBar: CustomBottomNavBar(),
          body: IndexedStack(index: state.selectedIndex, children: pages),
        );
      },
    );
  }
}
