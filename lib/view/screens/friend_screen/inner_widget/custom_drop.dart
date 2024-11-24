// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
class CustomDrop extends StatelessWidget {
  final QuizController friendController = Get.find<QuizController>();
  CustomDrop({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
      alignment: Alignment.center,
        height: 50.h,
        //width: 80.w,
        padding: EdgeInsets.only(left: 10.w),
        decoration: BoxDecoration(
          color: AppColors.primary,
          //border: Border.all(color: AppColors.red_500, width: .7),
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              bottomLeft: Radius.circular(15)),
        ),
        child: DropdownButton<String>(
          hint: CustomText(
              text: AppStrings.country,
              fontSize: 12.w,
              color: AppColors.white,
              fontWeight: FontWeight.w700),
          borderRadius: BorderRadius.circular(15),
          elevation: 2,
          dropdownColor: AppColors.white,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.black_60,
          ),
          iconSize: 25,
          underline: const SizedBox(),
          //isExpanded: true, // This makes the dropdown full-width
          style:  GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 12.w,
          ),
          value: friendController.currentCetagory.value,
          onChanged: (String? newValue) {
            friendController.currentCetagory.value = newValue!;
          },
          items: friendController.cetagoryList.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: CustomText(
                text: item,
                color: AppColors.black_60,
                fontSize: 12.w,
                fontWeight: FontWeight.w500,
              ),
            );
          }).toList(),
        ),
      );
    });
  }
}