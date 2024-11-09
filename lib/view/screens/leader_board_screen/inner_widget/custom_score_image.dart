// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/inner_widget/custom_stack_profile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomScoreImage extends StatelessWidget {
  final String name;
  final String score;
  const CustomScoreImage({super.key, required this.name, required this.score});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomStackProfile(),
        CustomText(
          top: 10.h,
          text: name,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.white,
        ),
        SizedBox(height: 8.h),
        Container(
          height: 34.h,
          width: 80.w,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          child: Center(
            child: CustomText(
              text: score,
              fontSize: 14.h,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
