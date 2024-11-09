// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/inner_widget/custom_stack_profile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomLeaderRow extends StatelessWidget {
  const CustomLeaderRow({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        height: 80.h,
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20,),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment:
            CrossAxisAlignment.center,
            children: [
              CustomText(
                text: "1",
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: AppColors.neutral03,
              ),
              SizedBox(width: 20.w,),
              CustomStackProfile(),
              SizedBox(width: 20.w,),
              Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "Madelyn Dias",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.neutral,
                  ),
                  CustomText(
                    text: "950 XP",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.neutral03,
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
