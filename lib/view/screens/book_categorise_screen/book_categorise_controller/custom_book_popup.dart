// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CustomBookPopup extends StatelessWidget {

  final void Function()? onTap;
  const CustomBookPopup(
      {super.key,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomButton(onTap: (){
          Navigator.pop(context);
        },

          borderRadius: 4,
          isBorder: true,
          title: AppStrings.eustachian,
          fillColor: AppColors.primary,
          textColor: AppColors.white,
        ),
        SizedBox(height: 10.h,),
        CustomButton(onTap: (){
          Navigator.pop(context);
        },
          borderRadius: 4,
          isBorder: true,
          title: AppStrings.otis,
          fillColor: AppColors.primary,
          textColor: AppColors.white,
        ),
        SizedBox(height: 10.h,),
        CustomButton(onTap: (){
          Navigator.pop(context);
        },
          borderRadius: 4,
          isBorder: true,
          title: AppStrings.tonsillitis,
          fillColor: AppColors.primary,
          textColor: AppColors.white,
        )
      ],
    );
  }
}
