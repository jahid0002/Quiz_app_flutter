// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/inner_widget/custom_text_container_two.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBookContainer extends StatelessWidget {
  const CustomBookContainer({
    super.key,
    required this.question,
    required this.condition,
    required this.createAt,
    this.onTap,
    this.conditionColor,
    this.reviewModeButton,
    this.reviewModeCall = false,
    this.arrowButton, this.conditionButton,
  });

  final String question;
  final String condition;
  final String createAt;
  final VoidCallback? onTap;
  final Color? conditionColor;
  final VoidCallback? reviewModeButton;
  final bool? reviewModeCall;
  final VoidCallback? arrowButton;
  final VoidCallback? conditionButton;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h),
      child: Container(
        // height: 200.h,
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: question,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.neutral,
                maxLines: 5,
                textAlign: TextAlign.start,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                          onPressed: () {
                            if (arrowButton != null) arrowButton!();
                          },
                          icon: CustomImage(
                              imageSrc: AppIcons.arrownarrowright))),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ///=============== Date=========
                      Flexible(
                        flex: 2,
                        fit: FlexFit.tight,
                        child: CustomTextContainerTwo(
                          text: createAt,
                        ),
                      ),

                      ///=============== Menu Book=========
                      // Flexible(
                      //   flex: 1,
                      //   fit: FlexFit.tight,
                      //   child: Container(
                      //     padding:
                      //         EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      //     decoration: BoxDecoration(
                      //       color: AppColors.white,
                      //       borderRadius: BorderRadius.all(Radius.circular(8)),
                      //       border: Border.all(color: AppColors.neutral03),
                      //     ),
                      //     child: GestureDetector(
                      //       onTap: () {
                      //         Get.toNamed(AppRoutes.bookCategoriseScreen);
                      //       },
                      //       child: CustomImage(
                      //         imageSrc: AppIcons.book1,
                      //         height: 18,
                      //         width: 15,
                      //       ),
                      //     ),
                      //   ),
                      // ),

                      ///=============== Long Text Container=========
                      SizedBox(
                        width: 4.w,
                      ),
                      Flexible(
                        //fit: FlexFit.tight,
                        flex: 3,
                        child: GestureDetector( 
                          onTap: conditionButton,
                          child: Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: conditionColor ?? AppColors.green,
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                            ),
                            child: CustomText(
                              text: condition,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 4.w,
                      ),

                      Flexible(
                        flex: 2,
                        fit: FlexFit.tight,
                        child: reviewModeCall!
                            ? CustomLoader()
                            : GestureDetector(
                                onTap: reviewModeButton,
                                child: CustomTextContainerTwo(
                                  text: "+ Review",
                                ),
                              ),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
