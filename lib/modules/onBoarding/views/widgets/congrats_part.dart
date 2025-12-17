import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_string.dart';

import '../../../../core/constants/app_colors.dart' show AppColors;
import '../../../../core/constants/app_icons.dart' show AppIcons;

class CongratsPart extends StatelessWidget {
  final String headText;
  final String subtitleText;
  final String head2Text;
  final String subtitle2Text;
  final String head3Text;
  final String subtitle3Text;
  final String image1;
  final String points;
  Widget? image2;
  String? icon;
  CongratsPart({
    super.key,
    required this.headText,
    required this.subtitleText,
    required this.head2Text,
    required this.subtitle2Text,
    required this.head3Text,
    required this.subtitle3Text,
    this.icon,
    required this.image1,
    this.image2,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return Stack(
      alignment: Alignment.topCenter,
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.lightWhiteColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.lightBlueColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  textDirection: isArabic
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(AppIcons.pointsIcon),
                    SizedBox(width: 5),
                    Text(
                      "+${points} ${AppString.pts.tr}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.borderBlueColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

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
                          SvgPicture.asset(icon ?? '', height: 18),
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

        Positioned(
          top: -70,
          child: Image.asset(image1, width: 162, height: 124),
        ),
        image2 ?? SizedBox(),
      ],
    );
  }
}
