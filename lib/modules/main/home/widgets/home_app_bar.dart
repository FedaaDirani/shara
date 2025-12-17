import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shrara_app/core/constants/app_routes.dart';
import 'package:shrara_app/modules/questions/view/question_details/question_details.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';

class HomeAppBar extends StatefulWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _HomeAppBarState extends State<HomeAppBar> {
  String? userName;

  @override
  void initState() {
    super.initState();
    loadUserName();
  }

  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('userName') ?? '';
    print('load user name: $name');
    setState(() {
      userName = name;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: InkWell(
        onTap: () {
          Get.to(QuestionDetailsPage());
        },
        child: Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.lightGreyColor, width: 1),
            color: AppColors.whiteColor,
          ),
          child: Text(
            userName != null && userName!.isNotEmpty
                ? userName![0].toUpperCase()
                : '?',
            style: TextStyle(
              color: AppColors.enabledButtonColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      elevation: 0.0,
      actions: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: InkWell(
            onTap: () {
              Get.toNamed(AppRoutes.notificationPage);
            },
            child: SvgPicture.asset(AppIcons.notifyIcon),
          ),
        ),
      ],
    );
  }
}
