// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/inner_widget/custom_quiz_question_row.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class QuizQuestionScreen extends StatelessWidget {
  const QuizQuestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: SvgPicture.asset(
              AppImages.quizImage,
              fit: BoxFit.cover,
            ),
          ),
          // Custom App Bar
          CustomAppBar(appBarContent: AppStrings.quizQuestion),

          // Main Content Positioned
          Positioned(
            top: 120.h,
            left: 0,
            right: 0,
            bottom: 0,  // Specify bottom to take full screen height
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.primary, AppColors.white],
                  ),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30.r),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Title
                      CustomText(
                        text: AppStrings.quizQuestionTitle,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20.h),

                      // Expanded scrollable area
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.zero,
                          physics: BouncingScrollPhysics(),
                          children: [
                            // Question Rows
                            Column(
                              children: List.generate(8, (index) {
                                return CustomQuizQuestionRow();
                              }),
                            ),
                            SizedBox(height: 20.h),

                            // Description Box
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: CustomText(
                                  text:
                                  "Bacterial tonsillitis often presents with fever, sore throat, tonsillar exudates, and tender anterior cervical lymphadenopathy, whereas viral infections frequently include cough and other respiratory symptoms.",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.neutral,
                                  maxLines: 5,
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: NavBar(currentIndex: 3),
    );
  }
}
