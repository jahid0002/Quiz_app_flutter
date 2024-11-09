// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class PartnerScreen extends StatelessWidget {
  const PartnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: (){
          Get.toNamed(AppRoutes.quizScreen);
        },
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: SvgPicture.asset(
                AppImages.partnerImage,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 80.h,
              left: 40,
              child: Column(
                children: [
                  Stack(
                    children: [
                      ///================== Profile Image ====================
                      CustomNetworkImage(
                        imageUrl: AppConstants.profileImage,
                        height: 120.h,
                        width: 120.w,
                        boxShape: BoxShape.circle,
                      ),
                      ///================== Flag Image ====================
                      Positioned(
                          bottom: 0,
                          right: 0,
                          child: CustomImage(
                              imageSrc: AppIcons.flag1,
                              height: 40.h,
                              width: 40.w)),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Container(
                    height: 40,
                    width: 170.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ///================== Name ====================
                        CustomText(
                          text: "Nahid",
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                        ),
                        Container(
                          height: 20.h,
                          width: 1.w,
                          color: AppColors.white,
                        ),

                        ///================== Rank ====================
                        CustomText(
                          text: "22",
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                  ),
                  CustomText(
                    top: 10.h,
                    text: "University",
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                  ),
                  CustomText(
                    top: 10.h,
                    text: "King's College London",
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.neutral,
                  ),
                ],
              ),
            ),
        Positioned(
          bottom: 80.h,
          right: 40,
          child: Column(
            children: [
              Stack(
                children: [
                  ///================== Profile Image ====================
                  CustomNetworkImage(
                    imageUrl: AppConstants.profileImage,
                    height: 120.h,
                    width: 120.w,
                    boxShape: BoxShape.circle,
                  ),
                  ///================== Flag Image ====================
                  Positioned(
                      bottom: 0,
                      right: 0,
                      child: CustomImage(
                          imageSrc: AppIcons.flag1,
                          height: 40.h,
                          width: 40.w)),
                ],
              ),
              SizedBox(
                height: 15.h,
              ),
              Container(
                height: 40,
                width: 170.w,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ///================== Name ====================
                    CustomText(
                      text: "Nahid",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                    Container(
                      height: 20.h,
                      width: 1.w,
                      color: AppColors.white,
                    ),

                    ///================== Rank ====================
                    CustomText(
                      text: "22",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
              CustomText(
                top: 10.h,
                text: "University",
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.white,
              ),
              CustomText(
                top: 10.h,
                text: "King's College London",
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.neutral,
              ),
            ],
          ),
        ),],
        ),
      ),
    );
  }
}
