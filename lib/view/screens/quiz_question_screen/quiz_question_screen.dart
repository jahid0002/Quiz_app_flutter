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
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/inner_widget/custom_quiz_question_row.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/quiz_question_controller/quiz_question_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class QuizQuestionScreen extends StatelessWidget {
  QuizQuestionScreen({super.key});

  final QuizQuestionController quizQuestionController =
      Get.find<QuizQuestionController>();
  final QuizController quizController = Get.find<QuizController>();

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
          Obx(() {
            return CustomAppBar(
              appBarContent: AppStrings.quizQuestion,
              suffixIcon: quizQuestionController.reviewModeList.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        //=================== Delete pop up show hobe

                        quizQuestionController.showDeletePopUp(
                          id: quizQuestionController
                                  .reviewModeList[0].mainId?.id ??
                              "",
                        );
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        size: 22.w,
                        color: AppColors.white,
                      ),
                    )
                  : SizedBox(),
            );
          }),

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
                          width: index == quizQuestionController.tabIndex.value
                              ? screenWidth / 2.2
                              : screenWidth / 3.8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                            color:
                                quizQuestionController.tabIndex.value == index
                                    ? AppColors.primary
                                    : AppColors.white.withOpacity(0),
                          ),
                          child: index == quizQuestionController.tabIndex.value
                              ? CustomText(
                                  text:
                                      "${quizQuestionController.tabList[index]} ${quizQuestionController.reviewModeList.length}",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.white,
                                )
                              : CustomText(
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
              switch (quizQuestionController.rxRequestStatus.value) {
                case Status.loading:
                  return Center(
                    child: CustomLoader(),
                  );
                case Status.internetError:
                  return GeneralErrorScreen(
                    onTap: () => quizQuestionController.getAllReviewMode(),
                  );
                case Status.error:
                  return GeneralErrorScreen(
                    onTap: () => quizQuestionController.getAllReviewMode(),
                  );
                case Status.completed:
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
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
                        child: quizQuestionController.reviewModeList.isNotEmpty
                            ? ListView(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                children: List.generate(1, (index) {
                                  final data = quizQuestionController
                                      .reviewModeList[index];
                                  return Column(
                                    children: [
                                      //========================= Quiz Question ==============================
                                      CustomText(
                                        text: data.mainId?.question ?? '',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.white,
                                        maxLines: 10,
                                        textAlign: TextAlign.start,
                                      ),
                                      SizedBox(height: 20.h),

                                      // Expanded scrollable area
                                      Column(
                                        children: [
                                          //========================= Quiz Question Options ==============================
                                          CustomQuizQuestionRow(
                                            optionsName: "A",
                                            optionsValue:
                                                data.mainId?.options?.optionA ??
                                                    '',
                                            onTap: () {
                                              quizQuestionController
                                                  .reviewModeAnswer(
                                                      questionId:
                                                          data.mainId?.id ?? '',
                                                      option: data
                                                              .mainId
                                                              ?.options
                                                              ?.optionA ??
                                                          '',
                                                      answer: data
                                                              .mainId
                                                              ?.options
                                                              ?.answer ??
                                                          '',
                                                      optionName: "A");
                                            },
                                            color: quizQuestionController
                                                .optionsA.value,
                                          ),
                                          CustomQuizQuestionRow(
                                            optionsName: "B",
                                            optionsValue:
                                                data.mainId?.options?.optionB ??
                                                    '',
                                            onTap: () {
                                              quizQuestionController
                                                  .reviewModeAnswer(
                                                      questionId:
                                                          data.mainId?.id ?? '',
                                                      option: data
                                                              .mainId
                                                              ?.options
                                                              ?.optionB ??
                                                          '',
                                                      answer: data
                                                              .mainId
                                                              ?.options
                                                              ?.answer ??
                                                          '',
                                                      optionName: "B");
                                            },
                                            color: quizQuestionController
                                                .optionsB.value,
                                          ),
                                          CustomQuizQuestionRow(
                                            optionsName: "C",
                                            optionsValue:
                                                data.mainId?.options?.optionC ??
                                                    '',
                                            onTap: () {
                                              quizQuestionController
                                                  .reviewModeAnswer(
                                                      questionId:
                                                          data.mainId?.id ?? '',
                                                      option: data
                                                              .mainId
                                                              ?.options
                                                              ?.optionC ??
                                                          '',
                                                      answer: data
                                                              .mainId
                                                              ?.options
                                                              ?.answer ??
                                                          '',
                                                      optionName: "C");
                                            },
                                            color: quizQuestionController
                                                .optionsC.value,
                                          ),
                                          CustomQuizQuestionRow(
                                            optionsName: "D",
                                            optionsValue:
                                                data.mainId?.options?.optionD ??
                                                    '',
                                            onTap: () {
                                              quizQuestionController
                                                  .reviewModeAnswer(
                                                      questionId:
                                                          data.mainId?.id ?? '',
                                                      option: data
                                                              .mainId
                                                              ?.options
                                                              ?.optionD ??
                                                          '',
                                                      answer: data
                                                              .mainId
                                                              ?.options
                                                              ?.answer ??
                                                          '',
                                                      optionName: "D");
                                            },
                                            color: quizQuestionController
                                                .optionsD.value,
                                          ),
                                          CustomQuizQuestionRow(
                                            optionsName: "E",
                                            optionsValue:
                                                data.mainId?.options?.optionE ??
                                                    '',
                                            onTap: () {
                                              quizQuestionController
                                                  .reviewModeAnswer(
                                                      questionId:
                                                          data.mainId?.id ?? '',
                                                      option: data
                                                              .mainId
                                                              ?.options
                                                              ?.optionE ??
                                                          '',
                                                      answer: data
                                                              .mainId
                                                              ?.options
                                                              ?.answer ??
                                                          '',
                                                      optionName: "E");
                                            },
                                            color: quizQuestionController
                                                .optionsE.value,
                                          ),

                                          // SizedBox(height: 05.h),

                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: IconButton(
                                              onPressed: () {
                                                quizQuestionController
                                                    .nextButtonAction();
                                              },
                                              icon: Icon(
                                                Icons.arrow_forward,
                                                color: AppColors.primary,
                                                size: 22.w,
                                              ),
                                            ),
                                          ),

                                          //   SizedBox(height: 10.h),

                                          // Description Box
                                          data.mainId?.explanation != null
                                              ? Container(
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            15.0),
                                                    //================ Description Text =================
                                                    child: CustomText(
                                                      text: data.mainId
                                                              ?.explanation ??
                                                          "",
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: AppColors.neutral,
                                                      maxLines: 10,
                                                      textAlign:
                                                          TextAlign.start,
                                                    ),
                                                  ),
                                                )
                                              : SizedBox(),
                                        ],
                                      ),
                                      SizedBox(height: 20.h),
                                    ],
                                  );
                                }),
                              )
                            : Center(
                                child: CustomText(
                                  text: AppStrings.noReviewModeFound,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.white,
                                ),
                              ),
                      ),
                    ),
                  );
              }
            }),
          ),
        ],
      ),
    );
  }
}
