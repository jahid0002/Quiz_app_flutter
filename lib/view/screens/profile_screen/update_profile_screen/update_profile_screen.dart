// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class UpdateProfileScreen extends StatelessWidget {
  const UpdateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.accountInformation),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomFormCard(
                  hintText: AppStrings.fullName,
                  title: AppStrings.fullName,
                  controller: TextEditingController()),
              ///================== Country ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: AppStrings.country,
                  title: AppStrings.country,
                  controller: TextEditingController()),
              ///================== university ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: AppStrings.universityName,
                  title: AppStrings.university,
                  controller: TextEditingController()),
              ///================== profession ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.keyboard_arrow_down,color: AppColors.neutral03,),
                  hintText: AppStrings.profession,
                  title: AppStrings.profession,
                  controller: TextEditingController()),
              ///================== Email ====================
              CustomFormCard(
                prefixIcon: Icon(Icons.email_outlined,color: AppColors.neutral03,),
                  hintText: AppStrings.hindEmail,
                  title: AppStrings.email,
                  controller: TextEditingController()),
              SizedBox(height: 50.h,),
              ///================== update  Button ====================
              CustomButton(
                onTap: () {
                  //Get.toNamed(AppRoutes.loginScreen);
                },
                title: AppStrings.update,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
