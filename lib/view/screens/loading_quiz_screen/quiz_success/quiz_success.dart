// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_slider/custom_slider.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class QuizSuccess extends StatelessWidget {
  const QuizSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: SvgPicture.asset(
              AppImages.quizImage,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                top: 80.h,
                left: 0,
                right: 0,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ///================== 1st Person =================
                      Column(
                        children: [
                          Stack(
                            children: [
                              ///================== Profile Image ====================
                              CustomNetworkImage(
                                imageUrl: AppConstants.profileImage,
                                height: 50.h,
                                width: 50.w,
                                boxShape: BoxShape.circle,
                              ),

                              ///================== Flag Image ====================
                              Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: CustomImage(
                                      imageSrc: AppIcons.flag1,
                                      height: 20.h,
                                      width: 20.w)),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Container(
                            height: 35,
                            width: 100.w,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                            child: Center(
                              child: CustomText(
                                text: "Nahid",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          CustomText(
                            top: 10.h,
                            text: "+10",
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ],
                      ),

                      ///================== VS Icon ====================
                      CustomImage(imageSrc: AppIcons.vsIcon),

                      ///================== 2nd Person =================
                      Column(
                        children: [
                          Stack(
                            children: [
                              ///================== Profile Image ====================
                              CustomNetworkImage(
                                imageUrl: AppConstants.profileImage,
                                height: 50.h,
                                width: 50.w,
                                boxShape: BoxShape.circle,
                              ),

                              ///================== Flag Image ====================
                              Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: CustomImage(
                                      imageSrc: AppIcons.flag1,
                                      height: 20.h,
                                      width: 20.w)),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Container(
                            height: 35,
                            width: 100.w,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                            child: Center(
                              child: CustomText(
                                text: "Nahid",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          CustomText(
                            top: 10.h,
                            text: "+10",
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: "-10",
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.red,
                        right: 20,
                      ),
                      CustomSlider(
                        height: 12,
                        currentWidth: 250,
                        currentValue: 50,
                        min: 0,
                        max: 100,
                      ),
                    ],
                  ),

                  ///================== Name =================
                  CustomText(
                    top: 20.h,
                    text: "Mehedi Hassan",
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),

                  ///================== Congratulation =================
                  CustomText(
                    text: "Congratulation",
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: AppColors.neutral,
                    bottom: 20.h,
                  ),
                  CustomImage(imageSrc: AppIcons.congratulationicon),
                  ///================== Congratulation =================
                  CustomText(
                    top: 10.h,
                    text: "+20 XP",
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: AppColors.neutral,
                    bottom: 20.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20,),
                    child: Column(
                      children: [
                        CustomButton(
                          height: 45.h,
                          onTap: (){},title: AppStrings.rematch,),
                        SizedBox(height: 10.h,),
                        CustomButton(
                          height: 45.h,
                          fillColor: Colors.transparent,
                          isBorder: true,
                          borderWidth: 1,
                          textColor: AppColors.primary,
                          onTap: (){},title: AppStrings.findOpponent,),
                        SizedBox(height: 10.h,),
                        CustomButton(
                          height: 45.h,
                          fillColor: Colors.transparent,
                          isBorder: true,
                          borderWidth: 1,
                          textColor: AppColors.primary,
                          onTap: (){
                            Get.toNamed(AppRoutes.homeScreen);
                          },title: AppStrings.backToHome,),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
