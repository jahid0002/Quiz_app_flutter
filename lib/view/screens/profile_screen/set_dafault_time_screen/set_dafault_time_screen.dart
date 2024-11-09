// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class SetDafaultTimeScreen extends StatelessWidget {
  const SetDafaultTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.reviewModeSettingsName),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: "24 h",
                  title: AppStrings.setIncorrectQuestionInterval,
                  controller: TextEditingController()),
              SizedBox(width: 5.w,),
              ///================== interval ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: "24 h",
                  title: "Set 1st interval time",
                  controller: TextEditingController()),
              ///================== interval ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: "24 h",
                  title: "Set 2nd interval time",
                  controller: TextEditingController()),
              ///================== interval ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: "24 h",
                  title: "Set 3rd interval time",
                  controller: TextEditingController()),
              ///================== interval ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: "24 h",
                  title: "Set 4th interval time",
                  controller: TextEditingController()),
              ///================== interval ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: "24 h",
                  title: "Set 5th interval time",
                  controller: TextEditingController()),
              ///================== interval ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: "24 h",
                  title: "Set 6th interval time",
                  controller: TextEditingController()),

              SizedBox(height: 50.h,),
              ///================== update  Button ====================
              CustomButton(
                onTap: () {
                  //Get.toNamed(AppRoutes.loginScreen);
                },
                title: AppStrings.update,
                fillColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
