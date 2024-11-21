// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSettingContainer extends StatelessWidget {
  final String imageSrc;
  final String name;
  final String title;
  final Function()? onTap;
  const CustomSettingContainer({super.key, required this.imageSrc, required this.name, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Container(
          padding: EdgeInsets.all(15),
          width: MediaQuery.sizeOf(context).width,
          decoration: BoxDecoration(
            color: AppColors.lightWhite,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CustomImage(
                    height: 50.h,
                    width: 50.w,
                    imageSrc: imageSrc,
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: name,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.neutral,
                      ),
                      CustomText(
                        text: title,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.neutral03,
                        maxLines: 2,

                        textAlign: TextAlign.start,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
              Icon(
                Icons.arrow_forward_ios_sharp,
                color: AppColors.neutral03,
                size: 18,
              )
            ],
          ),
        ),
      ),
    );
  }
}
