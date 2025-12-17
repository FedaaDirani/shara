import 'package:flutter/material.dart';
import 'package:shrara_app/core/constants/app_images.dart';

import '../../../../core/constants/app_colors.dart' show AppColors;

class JennyComingSoonDetails extends StatelessWidget {
  final String headText;
  final String subtitleText;
  final String head2Text;
  final String subtitle2Text;
  final String head3Text;
  final String subtitle3Text;
  String? icon;
  final gradient = const LinearGradient(
    colors: [
      Color(0xFFA87FF3),
      Color(0xFF4A90E2),
      Color(0xFFF76C6C),
      Color(0xFFF5A623),
    ],
  );
  JennyComingSoonDetails({
    super.key,
    required this.headText,
    required this.subtitleText,
    required this.head2Text,
    required this.subtitle2Text,
    required this.head3Text,
    required this.subtitle3Text,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return SizedBox(
      width: double.infinity,
      // height: 25.h,
      child: Stack(
        // alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -230,
            child: Container(
              // height: 287,
              // width: 380,
              constraints: BoxConstraints(minHeight: 280, minWidth: 350),
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
                gradient: gradient,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(50),
                    topLeft: Radius.circular(50),
                  ),
                  image: DecorationImage(
                    image: AssetImage(AppImages.onBoarding1Image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Container(
            // width: 380,
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.lightWhiteColor,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Column(
              children: [
                const SizedBox(height: 10),

                Text(
                  headText,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitleText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.titleTextColor,
                  ),
                ),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          head2Text,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondaryTextColor,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          subtitle2Text,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackColor,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 1,
                      height: 44,
                      color: AppColors.lightGreyColor,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          head3Text,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondaryTextColor,
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            // SvgPicture.asset(icon ?? '', height: 18),
                            Text(
                              subtitle3Text,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
