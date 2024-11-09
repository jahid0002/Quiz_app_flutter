// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_slider/custom_slider.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/inner_widget/custom_quiz_row.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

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
              padding: const EdgeInsets.only(
                top: 80,
                left: 20,
                right: 20,
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    width: MediaQuery.sizeOf(context).width,
                    decoration: BoxDecoration(
                        color: AppColors.purple.withOpacity(0.5),
                        borderRadius: BorderRadius.all(Radius.circular(10))),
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
                                  height: 15.h,
                                ),
                                Container(
                                  height: 35,
                                  width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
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
                                  height: 15.h,
                                ),
                                Container(
                                  height: 35,
                                  width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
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
                          height: 20.h,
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
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ///================== 1 =================
                      CustomText(
                        text: "1",
                        fontSize: 80,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
              
                      ///================== / =================
                      CustomText(
                        text: "/",
                        fontSize: 80,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
              
                      ///================== 8 =================
                      Column(
                        children: [
                          SizedBox(
                            height: 40.h,
                          ),
                          CustomText(
                            text: "8",
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                  CustomText(
                    text:
                        "What is the normal range for adult body temperature?",
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    color: AppColors.neutral,
                    bottom: 30.h,
                  ),
                 Column(
                   children: [
                     GestureDetector(
                         onTap: (){
                           Get.toNamed(AppRoutes.quizSuccess);
                         },
                         child: CustomQuizRow()),
                     CustomQuizRow(),
                     CustomQuizRow(),
                     CustomQuizRow(),
                     CustomQuizRow(),
                     CustomQuizRow(),
                     SizedBox(height: 40.h,),
                   ],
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
