// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:get/get.dart';
// import 'package:shrara_app/core/constants/app_images.dart';
// import 'package:shrara_app/core/constants/app_routes.dart';
// import 'package:shrara_app/modules/questions/bloc/question_event.dart';
// import 'package:shrara_app/modules/questions/view/widgets/custom_highlited_question_part.dart';
// import 'package:sizer/sizer.dart';
//
// import '../../../core/constants/app_colors.dart';
// import '../../../core/constants/app_icons.dart';
// import '../../../core/shared/onBoarding_appBar.dart';
// import '../../../core/shared/subtitle_text.dart';
// import '../../onBoarding/views/widgets/custom_button.dart';
// import '../bloc/question_bloc.dart';
// import '../bloc/question_state.dart';
//
// class HighlitedQuestionPage extends StatelessWidget {
//   List questions = [
//     QuestionModel(
//       icon: AppIcons.maleIcon,
//       label: 'Foundation',
//       value: 'Foundation',
//     ),
//     QuestionModel(icon: AppIcons.maleIcon, label: 'Problem', value: 'Problem'),
//     QuestionModel(icon: AppIcons.femaleIcon, label: 'Trust', value: 'Trust'),
//     QuestionModel(
//       icon: AppIcons.femaleIcon,
//       label: 'Responsibility',
//       value: 'Responsibility',
//     ),
//     QuestionModel(
//       icon: AppIcons.femaleIcon,
//       label: 'Conclusion',
//       value: 'Conclusion',
//     ),
//   ];
//   HighlitedQuestionPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     return BlocBuilder<QuestionBloc, QuestionState>(
//       builder: (context, state) {
//         return Scaffold(
//           appBar: onBoardingAppBar(text: '2/6', width: width * 0.2),
//           body: ListView(
//             // crossAxisAlignment: CrossAxisAlignment.start,
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//             children: [
//               SubtitleText(subtitle: 'What does the highlighted word mean?'),
//               SizedBox(height: 8),
//               RichText(
//                 text: TextSpan(
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontSize: 20,
//                     height: 1.5,
//                     fontWeight: FontWeight.w500,
//                   ),
//                   children: [
//                     TextSpan(text: '“Communication is the '),
//                     TextSpan(
//                       text: ' base ',
//                       style: TextStyle(
//                         backgroundColor: AppColors.greenHighliteColor,
//                         color: AppColors.titleTextColor,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     TextSpan(text: ' of human relationships.”'),
//                   ],
//                 ),
//               ),
//
//               SizedBox(height: 28),
//               Column(
//                 children: List.generate(questions.length, (index) {
//                   final question = questions[index];
//                   return CustomHighlitedQuestionPart(questionModel: question);
//                 }),
//               ),
//               SizedBox(height: 3.h),
//               state.isAnswered
//                   ? Container(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 15,
//                         vertical: 15,
//                       ),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: state.isCorrect
//                             ? AppColors.lightGreenColor
//                             : AppColors.lightRedColor,
//                       ),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             margin: EdgeInsets.only(top: 5, right: 8),
//                             width: 24,
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: state.isCorrect
//                                   ? AppColors.greenColor
//                                   : AppColors.redColor,
//                               border: Border.all(
//                                 color: AppColors.whiteColor,
//                                 width: 2,
//                               ),
//                             ),
//                             child: state.isCorrect
//                                 ? Image.asset(AppImages.doneImage)
//                                 : Image.asset(AppImages.alertImage),
//                           ),
//
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 state.isCorrect
//                                     ? 'You got it right!'
//                                     : 'Oops! Incorrect answer',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                   color: AppColors.titleTextColor,
//                                 ),
//                               ),
//                               Text(
//                                 state.isCorrect
//                                     ? 'Yay, let’s move to the next one.'
//                                     : 'No worries, give it another try.',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w400,
//                                   color: AppColors.titleTextColor,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     )
//                   : SizedBox(height: 70),
//               SizedBox(height: 12),
//               CustomButton(
//                 textButton: state.isAnswered ? 'Continue' : 'Submit',
//                 onTapButton: () {
//                   if (!state.isAnswered && state.selectedQuestion.isNotEmpty) {
//                     context.read<QuestionBloc>().add(SubmitAnswer());
//                   } else if (state.isAnswered) {
//                     context.read<QuestionBloc>().add(ContiueToNext());
//                     state.isCorrect
//                         ? Get.toNamed(AppRoutes.questionSuccessPage)
//                         : Get.toNamed(AppRoutes.offTrackPage);
//                   }
//                 },
//                 buttonColor: state.selectedQuestion.isNotEmpty
//                     ? AppColors.enabledButtonColor
//                     : AppColors.lightGreyColor,
//                 textButtonColor: state.selectedQuestion.isNotEmpty
//                     ? AppColors.whiteColor
//                     : AppColors.hintTextColor,
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
