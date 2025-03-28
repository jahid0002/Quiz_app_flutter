// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_part_screen/quiz_part_controller/quiz_part_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/inner_widget/custom_quiz_question_row.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class QuizQuestionPartScreen extends StatelessWidget {
  QuizQuestionPartScreen({super.key});
  final QuizPartController quizPartController = Get.find<QuizPartController>();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Obx(() {
        return Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: SvgPicture.asset(
                AppImages.quizImage,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    CustomAppBar(appBarContent: AppStrings.quizQuestion),
                    Container(
                      height: 50.h,
                      width: screenWidth,
                      decoration: BoxDecoration(
                        color: AppColors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(
                              quizPartController.tabNamelist.length, (index) {
                            return GestureDetector(
                              onTap: () {
                                quizPartController.currentIndex.value = index;
                                quizPartController.update();
                              },
                              child: Container(
                                alignment: Alignment.center,
                                height: 40.h,
                                width: screenWidth / 2.6,
                                decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(16)),
                                  color: quizPartController
                                      .currentIndex.value ==
                                      index
                                      ? AppColors.primary
                                      : AppColors.white.withOpacity(0),
                                ),
                                child: CustomText(
                                  text: quizPartController.tabNamelist[index],
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.white,
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                    SizedBox(height: 40.h),
                    Container(
                      width: screenWidth,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [AppColors.primary, AppColors.white]),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(30.r),
                          topLeft: Radius.circular(30.r),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                        child: Column(
                          children: [
                            CustomText(
                              text: AppStrings.quizQuestionTitle,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                              maxLines: 3,
                              textAlign: TextAlign.center,
                              bottom: 20.h,
                            ),
                            ListView(
                              shrinkWrap: true,
                              children: List.generate(8, (index) {
                                return CustomQuizQuestionRow(optionsName: '', optionsValue: '', onTap: () {  },);
                              }),
                            ),
                            SizedBox(height: 20.h),
                            Container(
                              width: screenWidth,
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
                            SizedBox(height: 80.h),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}
