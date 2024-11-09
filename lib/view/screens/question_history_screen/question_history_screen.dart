// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/nav_bar/nav_bar.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/inner_widget/custom_book_container.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/question_container/question_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class QuestionHistoryScreen extends StatelessWidget {
  QuestionHistoryScreen({super.key});
  final QuestionContainer questionContainer = Get.find<QuestionContainer>();

  @override
  Widget build(BuildContext context) {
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
            CustomAppBar(appBarContent: AppStrings.questionHistory),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                  top: 120.h,
                  left: 20,
                  right: 20,
                ),
                child: Column(
                  children: [
                    Row(
                        children: List.generate(
                            questionContainer.tabNamelist.length, (index) {
                      return GestureDetector(
                        onTap: () {
                          questionContainer.currentIndex.value = index;
                          questionContainer.update();
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Container(
                            padding: EdgeInsets.all(10),
                            alignment: Alignment.center,
                            //  height: 50.h,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              color: questionContainer.currentIndex.value == index
                                  ? AppColors.white
                                  : AppColors.primary,
                            ),
                            child: CustomText(
                              text: questionContainer.tabNamelist[index],
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      );
                    })),
                    SizedBox(
                      height: 10.h,
                    ),
                    ///================= Flagged Question Container =================
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 170.w,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: AppColors.primary,
                            border:
                                Border.all(color: AppColors.white, width: 1),
                            borderRadius: BorderRadius.circular(12)),
                        child: Center(
                          child: GestureDetector(
                            onTap: (){
                              Get.toNamed(AppRoutes.quizQuestionScreen);
                            },
                            child: CustomText(
                              text: "Flagged question only",
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),

                    ///================= Book Container =================
                 if(questionContainer.currentIndex.value == 0)
                   Column(
                    children: [
                      CustomBookContainer(),
                      CustomBookContainer(),
                      CustomBookContainer(),
                    ],
                                     ),
                    if(questionContainer.currentIndex.value == 1)
                      Column(
                        children: [
                          CustomBookContainer(),
                          CustomBookContainer(),
                        ],
                      ),
                    if(questionContainer.currentIndex.value == 2)
                      Column(
                        children: [
                          CustomBookContainer(),

                        ],
                      )
                  ],
                ),
              ),
            )
          ],
        );
      }),
      bottomNavigationBar: NavBar(currentIndex: 1),
    );
  }
}
