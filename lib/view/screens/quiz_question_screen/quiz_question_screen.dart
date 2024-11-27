// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/inner_widget/custom_quiz_question_row.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/quiz_question_controller/quiz_question_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class QuizQuestionScreen extends StatelessWidget {
  QuizQuestionScreen({super.key});

  final QuizQuestionController quizQuestionController =
      Get.find<QuizQuestionController>();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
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

          Positioned(
            top: 120.h,
            left: 0,
            right: 0,
            child: Obx(() {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                child: Container(
                  // height: 50.h,
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(.5),
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                        quizQuestionController.tabList.length, (index) {
                      return GestureDetector(
                        onTap: () {
                          quizQuestionController.tabIndex.value = index;
                          quizQuestionController.update();
                          quizQuestionController.getAllReviewMode();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 40.h,
                          width: screenWidth / 2.8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                            color:
                                quizQuestionController.tabIndex.value == index
                                    ? AppColors.primary
                                    : AppColors.white.withOpacity(0),
                          ),
                          child: CustomText(
                            text: quizQuestionController.tabList[index],
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.white,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              );
            }),
          ),

          // Main Content Positioned
          Positioned(
            top: 180.h, 
            left: 0,
            right: 0,
            bottom: 0, // Specify bottom to take full screen height
            child: Obx(() {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                      child: Expanded(
                        child: ListView(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          children: List.generate(quizQuestionController.reviewModeList.length, (index) {
                            return Column(
                              children: [
                                //========================= Quiz Question ==============================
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
                                Column(
                                  children: [
                                    //========================= Quiz Question Options ==============================
                                    CustomQuizQuestionRow(), 
                                    CustomQuizQuestionRow(),
                                    CustomQuizQuestionRow(),
                                    CustomQuizQuestionRow(),
                                    CustomQuizQuestionRow(), 
                                     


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
                                        //================ Description Text =================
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
                                SizedBox(height: 20.h),
                              ],
                            );
                          }),
                        ),
                      )),
                ),
              );
            }),
          ),
        ],
      ),
      // bottomNavigationBar: NavBar(currentIndex: 3),
    );
  }
}
