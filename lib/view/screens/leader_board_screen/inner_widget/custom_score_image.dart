// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/inner_widget/custom_stack_profile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomScoreImage extends StatelessWidget {
  final String name;
  final String score;
  final double? height;
  final double? width; 
  final String? imageSrc;
  final String? countryFlag;

  const CustomScoreImage({
    super.key,
    required this.name,
    required this.score,
    this.height,
    this.width, this.imageSrc, this.countryFlag,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomStackProfile(  
          imageSrc: imageSrc ?? AppConstants.unkown,
          countryFlag: countryFlag?? AppConstants.bdFlag,
          height: height,
          width: width,
        ),
        CustomTextName(
          top: 5.h,
          text: name,
          fontSize: 10.w,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
        SizedBox(height: 5.h),
        Container(
          // height: 34.h,
          // width: 80.w,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Center(
              child: CustomText(
                text: score,
                fontSize: 10.w,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
