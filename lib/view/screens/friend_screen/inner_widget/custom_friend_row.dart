// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/inner_widget/custom_stack_profile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class CustomFriendRow extends StatelessWidget {
  const CustomFriendRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, right: 10, left: 10,),
      child: Container(
       padding: EdgeInsets.all(10),
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 2,right: 2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment:
            CrossAxisAlignment.center,
            children: [
              Row(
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
                  ),
                ],
              ),
              CustomButton(onTap: (){
                Get.toNamed(AppRoutes.loadingQuizScreen);
              },title: AppStrings.play,height: 45,width: 60,)
            ],
          ),
        ),
      ),
    );
  }
}
