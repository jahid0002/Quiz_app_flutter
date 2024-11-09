// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class TermsConditionScreen extends StatelessWidget {
  const TermsConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.termsCondition),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: AppStrings.termsCondition,
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
                bottom: 30.h,
              ),
              CustomText(
                text: AppStrings.privacyPolicyTitle1,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.neutral03,
                bottom: 30.h,
                maxLines: 10,
                textAlign: TextAlign.start,
              ),
              CustomText(
                text: AppStrings.privacyPolicyTitle1,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.neutral03,
                bottom: 10.h,
                maxLines: 10,
                textAlign: TextAlign.start,
              ),


            ],
          ),
        ),
      ),
    );
  }
}
