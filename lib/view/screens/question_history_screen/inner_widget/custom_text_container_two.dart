// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
class CustomTextContainerTwo extends StatelessWidget {
  final String text;
  const CustomTextContainerTwo({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 5),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius:
        BorderRadius.all(Radius.circular(8)),
        border:
        Border.all(color: AppColors.neutral03),
      ),
      child: CustomText(
        text: text,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.neutral,
      ),
    );
  }
}
