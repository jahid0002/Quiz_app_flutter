// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustromProfileScore extends StatelessWidget {
  const CustromProfileScore({super.key, required this.xp}); 

  final String xp; 

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(left: 10, right: 10,bottom: 20),
      child: Container(
        padding: EdgeInsets.all(15),
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius:
          BorderRadius.all(Radius.circular(8.r)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomImage(imageSrc: AppIcons.winstreak),
            Container(
              height: 50.h,
              width: 2.w,
              color: AppColors.white,
            ),
            Column(
              children: [
                Icon(
                  Icons.star_border,
                  color: AppColors.white,
                  size: 35,
                ),
                CustomText(
                  text: "$xp XP",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
