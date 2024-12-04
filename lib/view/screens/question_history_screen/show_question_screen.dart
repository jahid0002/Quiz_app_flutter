// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/question_histroy_model/question_history_model.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_question_screen/inner_widget/custom_quiz_question_row.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ShowQuestionScreen extends StatelessWidget {
  const ShowQuestionScreen({super.key, required this.data});

  final QuestionHistoryModel data;

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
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
          CustomAppBar(appBarContent: 'Quiz Answer'),

          // Main Content Positioned
          Positioned(
              top: 180.h,
              left: 0,
              right: 0,
              bottom: 0, // Specify bottom to take full screen height
              child: Padding(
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
                      child: ListView(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        children: List.generate(1, (index) {
                          return Column(
                            children: [
                              //========================= Quiz Question ==============================
                              CustomText(
                                text: data.mainId?.question ?? '',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                                maxLines: 20,
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 20.h),

                              // Expanded scrollable area
                              Column(
                                children: [
                                  //========================= Quiz Question Options ==============================

                                  //============================= OPTIONS A ==============================//
                                  CustomQuizQuestionRow(
                                    optionsName: "A",
                                    optionsValue:
                                        data.mainId?.options?.optionA ?? '',
                                    onTap: () {},
                                    color: data.mainId?.options?.answer ==
                                            data.mainId?.options?.optionA
                                        ? AppColors.green
                                        : AppColors.white,
                                  ),
                                  //============================= OPTIONS B ==============================//
                                  CustomQuizQuestionRow(
                                    optionsName: "B",
                                    optionsValue:
                                        data.mainId?.options?.optionB ?? '',
                                    onTap: () {},
                                    color: data.mainId?.options?.answer ==
                                            data.mainId?.options?.optionB
                                        ? AppColors.green
                                        : AppColors.white,
                                  ),
                                  //============================= OPTIONS C ==============================//
                                  CustomQuizQuestionRow(
                                    optionsName: "C",
                                    optionsValue:
                                        data.mainId?.options?.optionC ?? '',
                                    onTap: () {},
                                    color: data.mainId?.options?.answer ==
                                            data.mainId?.options?.optionC
                                        ? AppColors.green
                                        : AppColors.white,
                                  ),
                                  //============================= OPTIONS D ==============================//
                                  CustomQuizQuestionRow(
                                    optionsName: "D",
                                    optionsValue:
                                        data.mainId?.options?.optionD ?? '',
                                    onTap: () {},
                                    color: data.mainId?.options?.answer ==
                                            data.mainId?.options?.optionD
                                        ? AppColors.green
                                        : AppColors.white,
                                  ),
                                  //============================= OPTIONS E ==============================//
                                  CustomQuizQuestionRow(
                                    optionsName: "E",
                                    optionsValue:
                                        data.mainId?.options?.optionE ?? '',
                                    onTap: () {},
                                    color: data.mainId?.options?.answer ==
                                            data.mainId?.options?.optionE
                                        ? AppColors.green
                                        : AppColors.white,
                                  ),

                                  SizedBox(height: 20.h),

                                  // Description Box
                                  // Container(
                                  //   width: double.infinity,
                                  //   decoration: BoxDecoration(
                                  //     color: AppColors.white,
                                  //     borderRadius:
                                  //         BorderRadius.circular(20),
                                  //   ),
                                  //   child: Padding(
                                  //     padding:
                                  //         const EdgeInsets.all(15.0),
                                  //     //================ Description Text =================
                                  //     child: CustomText(
                                  //       text:
                                  //           "Bacterial tonsillitis often presents with fever, sore throat, tonsillar exudates, and tender anterior cervical lymphadenopathy, whereas viral infections frequently include cough and other respiratory symptoms.",
                                  //       fontSize: 14,
                                  //       fontWeight: FontWeight.w400,
                                  //       color: AppColors.neutral,
                                  //       maxLines: 5,
                                  //       textAlign: TextAlign.start,
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                              SizedBox(height: 20.h),
                            ],
                          );
                        }),
                      )),
                ),
              )),
        ],
      ),
    );
  }
}
