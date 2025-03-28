

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/quiz_question_controller/quiz_question_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


class ShowDeletePopup extends StatelessWidget {
   ShowDeletePopup({super.key, required this.questionId});     

  final String questionId;     

  final QuizQuestionController quizQuestionController = Get.find<QuizQuestionController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Align( 
          alignment: Alignment.centerLeft,
          child: CustomText(
            text: "Are you sure?",
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            bottom: 10.h,
          ),
        ),
        // CustomText(
        //   text: 'dfbbbbbbbf',
        //   color: AppColors.neutral03,
        //   fontSize: 14,
        //   fontWeight: FontWeight.w400,
        //   bottom: 40.h,
        // ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomButton(
              width: 80.w,
              height: 35.h,
              onTap: () {
             //   Get.toNamed(AppRoutes.signUpSalonScreen); 
                    Get.back();   

                    quizQuestionController.deleteReviewModeQuestion(questionId: questionId);
              },
              title: 'Yes',
              fillColor: AppColors.red,
              textColor: AppColors.white,
              borderWidth: 1,isBorder: true, 
              fontSize: 12.w,
            ), 
            const Spacer(),
            CustomButton(
              width: 80.w,
              height: 35.h,
              onTap: () {
             //   Get.toNamed(AppRoutes.singUpScreen); 
             Get.back();
              },
              title: 'No', 
               fillColor: AppColors.green,
              textColor: AppColors.white,
              borderWidth: 1,isBorder: true, 
              fontSize: 12.w,
            )
          ],
        )
      ], 
    );
  }
} 