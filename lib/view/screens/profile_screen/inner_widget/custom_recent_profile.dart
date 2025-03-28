// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/inner_widget/custom_stack_profile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomRecentProfile extends StatelessWidget {
  const CustomRecentProfile(
      {super.key,
      required this.myImageSrc,
      required this.myCountryImageSrc,
      required this.oppoentImageSrc,
      required this.oppoentCountryImageSrc,
      this.xp,
      this.xpColor});

  final String myImageSrc;
  final String myCountryImageSrc;
  final String oppoentImageSrc;
  final String oppoentCountryImageSrc;
  final String? xp;
  final Color? xpColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ///================ Recent Matches Image ================
            CustomStackProfile(
              imageSrc: myImageSrc,
              countryFlag: myCountryImageSrc,
            ),
            CustomText(
              text: "VS",
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: AppColors.neutral,
            ),
            CustomStackProfile(
              imageSrc: oppoentImageSrc,
              countryFlag: oppoentCountryImageSrc,
            ),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: xpColor ?? AppColors.lightGreen,
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: Center(
                child: CustomText(
                  text: xp ?? "0",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 15.h),
        Container(
          height: 1.h,
          width: MediaQuery.of(context).size.width, // Corrected line
          color: AppColors.primary,
        ),
        SizedBox(height: 15.h),
      ],
    );
  }
}
