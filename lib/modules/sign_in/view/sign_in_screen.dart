import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shrara_app/core/constants/app_client.dart';
import 'package:shrara_app/core/constants/app_colors.dart';
import 'package:shrara_app/core/constants/app_icons.dart';
import 'package:shrara_app/core/constants/app_images.dart';
import 'package:shrara_app/core/constants/app_string.dart';
import 'package:shrara_app/core/shared/country_code_picker.dart';
import 'package:shrara_app/core/shared/header_text.dart';
import 'package:shrara_app/core/shared/onBoarding_appBar.dart';
import 'package:shrara_app/core/shared/subtitle_text.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_event.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart';
import 'package:sizer/sizer.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/services/apple_auth_service.dart';
import '../../../core/services/facbook_auth_service.dart';
import '../../../core/services/google_auth_services.dart';
import '../../../core/shared/custom_text_form_field.dart';

class SignInScreen extends StatelessWidget {
  String flag = 'assets/flags/ae.png';
  String dialCode = '+45';
  SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return Scaffold(
      appBar: onBoardingAppBar(title: SizedBox(), isArabic: isArabic),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(AppImages.signInImage),
              SizedBox(height: 32),
              HeaderText(text: AppString.readyToHangOut.tr),
              SizedBox(height: 8),
              SubtitleText(
                subtitle: AppString
                    .logInAndJoinTheFunShareYourMomentsAndNeverMissOutOnWhatsHappening
                    .tr,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32),
              BlocBuilder<MainBloc, MainState>(
                builder: (context, state) {
                  return Row(
                    spacing: 8,
                    children: [
                      InkWell(
                        onTap: () async {
                          final selected = await showCustomCountryPicker(
                            context,
                          );
                          if (selected != null) {
                            context.read<MainBloc>().add(
                              SelectedCountry(
                                selected.flagAsset,
                                selected.dialCode,
                              ),
                            );
                            print(selected.name);
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 20,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.lightGreyColor),
                            color: AppColors.whiteColor,
                          ),
                          child: Row(
                            children: [
                              FlagForFormFiled(
                                flag: state.flag,
                                prefix: state.dialCode,
                              ),
                              Icon(
                                Icons.keyboard_arrow_down,
                                size: 28,
                                color: AppColors.enabledButtonColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: customTextField(
                          hintText: AppString.mobileNumber.tr,
                          filled: true,
                          borderRadius: BorderRadius.circular(16),
                          fillColor: AppColors.whiteColor,
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 8.h),
              CustomButton(
                onTapButton: () {},
                buttonColor: AppColors.enabledButtonColor,
                textButtonColor: AppColors.lightGreyColor,
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      thickness: 1,
                      color: AppColors.greyTextColor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      AppString.or.tr,
                      style: TextStyle(
                        color: AppColors.greyTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      thickness: 1,
                      color: AppColors.greyTextColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 24,
                children: [
                  InkWell(
                    onTap: () async {
                      await GoogleAuthService(
                        ApiClient(baseUrl: AppConfig.BASE_URL),
                      ).signInWithGoogle();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.whiteColor,
                        border: Border.all(color: AppColors.lightGreyColor),
                      ),
                      child: SvgPicture.asset(AppIcons.googleIcon),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      await FacebookAuthService(
                        ApiClient(baseUrl: AppConfig.BASE_URL),
                      ).signInWithFacebook();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.whiteColor,
                        border: Border.all(color: AppColors.lightGreyColor),
                      ),
                      child: SvgPicture.asset(AppIcons.facbookIcon),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      await AppleAuthService(
                        ApiClient(baseUrl: AppConfig.BASE_URL),
                      ).signInWithApple();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.whiteColor,
                        border: Border.all(color: AppColors.lightGreyColor),
                      ),
                      child: SvgPicture.asset(AppIcons.appleIcon),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
