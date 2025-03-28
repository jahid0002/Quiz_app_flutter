// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomQuizRow extends StatelessWidget {
  const CustomQuizRow({
    super.key, required this.optionName, required this.option, required this.onTap, this.color, this.optionSize,
  
  });

  final String optionName;
  final String option;
  final VoidCallback onTap; 
  final Color? color; 
  final double? optionSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector( 
        onTap: onTap,
        child: Container(
        //  height: 50.h,
          width: MediaQuery.sizeOf(context).width,
          decoration: BoxDecoration(
              color:color ?? AppColors.green,
              borderRadius: BorderRadius.all(Radius.circular(30))),
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, 
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ///================== A =================
                Padding(
                  padding:  EdgeInsets.symmetric(vertical: 10.0),
                  child: Container(
                    height: 40.h,
                    width: 40.w,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.all(
                        Radius.circular(30),
                      ),
                    ),
                    child: Center(
                      child: CustomText(
                        text: optionName,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
        
                ///================== 36.1°C - 37.2°C =================
                SizedBox( 
                  width: 200.w,
                  child: CustomText(
                    text: option,
                    fontSize: optionSize??14.w,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white, 
                    maxLines: 3, 
                    textAlign: TextAlign.start,
                  ),
                ), 
                SizedBox(),
                // GestureDetector( 
                //   onTap: onTap,
                //   child: Container(
                //     height: 40.h,
                //     width: 40.w,
                //     decoration: BoxDecoration(
                //       color: AppColors.white,
                //       borderRadius: BorderRadius.all(
                //         Radius.circular(30),
                //       ),
                //     ),
                //     child: Icon(Icons.check, color: AppColors.primary),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
