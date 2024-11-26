// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomHomeRow extends StatelessWidget {
  const CustomHomeRow({super.key, required this.rank, required this.xp}); 

   final String rank; 
   final String xp;

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.all(10),
      width: MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
          boxShadow: [
            BoxShadow(
              color: AppColors.white.withOpacity(0.2),
              spreadRadius: 5,
              blurRadius: 7,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              CustomText(
                text: AppStrings.rank,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.white,
              ),
              CustomText(
                text: rank,
                fontSize: 34,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              )
            ],
          ),
          Container(
            height: 50.h,
            width: 2.w,
            color: AppColors.white,
          ),
          Column(
            children: [
              CustomText(
                text: AppStrings.xp,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.white,
              ),
              CustomText(
                text: xp,
                fontSize: 34,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              )
            ],
          ),
        ],
      ),
    );
  }
}
