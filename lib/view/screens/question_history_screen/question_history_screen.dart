// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/general_error.dart';
import 'package:flutter_project_quiz_app/view/components/nav_bar/nav_bar.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/inner_widget/custom_book_container.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/question_container/question_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class QuestionHistoryScreen extends StatelessWidget {
  QuestionHistoryScreen({super.key});
  final QuestionHistoryController questionContainer =
      Get.find<QuestionHistoryController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        switch (questionContainer.rxRequestStatus.value) {
          case Status.loading:
            return Center(
              child: CustomLoader(),
            );
          case Status.error:
            return Center(
              child: GeneralErrorScreen(
                onTap: () { 
                  questionContainer.getAllQuestionHistory();
                },
              ),
            );
          case Status.internetError:
            return Center(
                child: GeneralErrorScreen(
              onTap: () { 
                 questionContainer.getAllQuestionHistory();
              },
            ));
          case Status.completed:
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
                Padding(
                  padding: EdgeInsets.only(
                    top: 120.h,
                    left: 20,
                    right: 20,
                  ),
                  child: Column(
                    children: [
                      //======================= Tab Bar =======================
                      Row(
                          children: List.generate(
                              questionContainer.tabNamelist.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            questionContainer.currentIndex.value = index;
                            questionContainer.update();
                            questionContainer.getAllQuestionHistory();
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
                                color: questionContainer.currentIndex.value ==
                                        index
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
                
                      SizedBox(
                        height: 10.h,
                      ),
                
                      ///================= Book Container =================
                      //================= Build All Questions =================
                      if (questionContainer.currentIndex.value == 0)
                        Expanded(
                          child: ListView(  
                              padding: EdgeInsets.zero,
                            shrinkWrap: true, 
                            physics: BouncingScrollPhysics(), 
                                          
                              children: List.generate(
                                  questionContainer.questionHistoryList.length,
                                  (index) {
                            final data =
                                questionContainer.questionHistoryList[index];
                            return CustomBookContainer(
                              question: data.mainId?.question ?? '',
                              condition: data.mainId?.condition ?? '',
                              createAt: questionContainer.formatDate(
                                data.mainId?.createdAt ??
                                    '2024-11-20T09:35:33.360Z',
                              ),
                              conditionColor: data.isCorrect != null
                                  ? (data.isCorrect!
                                      ? AppColors.green
                                      : AppColors
                                          .red) // Use the `!` operator after null check
                                  : null,
                              reviewModeButton: () {
                                questionContainer.addReviewMode(
                                  index: index,
                                  mainId: data.mainId?.id ?? '',
                                  questionId: data.questionId ?? '',
                                  isCurrect: data.isCorrect ?? false,
                                  performAnswer: data.performAnswer ?? '',
                                );
                              },
                              reviewModeCall: index ==
                                          questionContainer
                                              .addReviewModeIndex.value &&
                                      questionContainer
                                              .addReviewModeLoading.value ==
                                          true
                                  ? true
                                  : false,
                            );
                          })),
                        ),
                      if (questionContainer.currentIndex.value == 1)
                        Expanded(
                          child: ListView(  
                              padding: EdgeInsets.zero,
                            shrinkWrap: true, 
                            physics: BouncingScrollPhysics(),
                              children: List.generate(
                                  questionContainer.questionHistoryList.length,
                                  (index) {
                            final data =
                                questionContainer.questionHistoryList[index];
                            return CustomBookContainer(
                              question: data.mainId?.question ?? '',
                              condition: data.mainId?.condition ?? '',
                              createAt: questionContainer.formatDate(
                                  data.mainId?.createdAt ??
                                      '2024-11-20T09:35:33.360Z'),
                              conditionColor: AppColors.red,
                              reviewModeButton: () {
                                questionContainer.addReviewMode(
                                  index: index,
                                  mainId: data.mainId?.id ?? '',
                                  questionId: data.questionId ?? '',
                                  isCurrect: data.isCorrect ?? false,
                                  performAnswer: data.performAnswer ?? '',
                                );
                              },
                              reviewModeCall: index ==
                                          questionContainer
                                              .addReviewModeIndex.value &&
                                      questionContainer
                                              .addReviewModeLoading.value ==
                                          true
                                  ? true
                                  : false,
                            );
                          })),
                        ),
                      if (questionContainer.currentIndex.value == 2)
                        Expanded(
                          child: ListView(  
                             padding: EdgeInsets.zero,
                            shrinkWrap: true, 
                            physics: BouncingScrollPhysics(),
                              children: List.generate(
                                  questionContainer.questionHistoryList.length,
                                  (index) {
                            final data =
                                questionContainer.questionHistoryList[index];
                            return CustomBookContainer(
                              question: data.mainId?.question ?? '',
                              condition: data.mainId?.condition ?? '',
                              createAt: questionContainer.formatDate(
                                data.mainId?.createdAt ??
                                    '2024-11-20T09:35:33.360Z',
                              ),
                              reviewModeButton: () {
                                questionContainer.addReviewMode(
                                  index: index,
                                  mainId: data.mainId?.id ?? '',
                                  questionId: data.questionId ?? '',
                                  isCurrect: data.isCorrect ?? false,
                                  performAnswer: data.performAnswer ?? '',
                                );
                              },
                              reviewModeCall: index ==
                                          questionContainer
                                              .addReviewModeIndex.value &&
                                      questionContainer
                                              .addReviewModeLoading.value ==
                                          true
                                  ? true
                                  : false,
                            );
                          })),
                        ),
                    ],
                  ),
                )
              ],
            );
        }
      }),
      bottomNavigationBar: NavBar(currentIndex: 1),
    );
  }
}
