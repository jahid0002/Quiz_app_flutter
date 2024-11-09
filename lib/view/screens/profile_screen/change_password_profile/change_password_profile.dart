// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class ChangePasswordProfile extends StatelessWidget {
  const ChangePasswordProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.createNewPassword),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomFormCard(
                  prefixIcon: Icon(Icons.lock_outline,color: AppColors.neutral03,),
                  hintText: AppStrings.enterYourNewPassword,
                  title: AppStrings.enterYourNewPassword,
                  isPassword: true,
                  controller: TextEditingController()),
              SizedBox(width: 5.w,),
              ///================== Country ====================
              CustomFormCard(
                  prefixIcon: Icon(Icons.lock_outline,color: AppColors.neutral03,),
                  hintText: AppStrings.confirmYourNewPassword,
                  title: AppStrings.enterYourNewPassword,
                  isPassword: true,
                  controller: TextEditingController()),

              SizedBox(height: 50.h,),
              ///================== update  Button ====================
              CustomButton(
                onTap: () {
                  //Get.toNamed(AppRoutes.loginScreen);
                },
                title: AppStrings.confirm,
                fillColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
