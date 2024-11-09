import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SingUpScreen extends StatelessWidget {
   SingUpScreen({super.key});
  final AuthController authController =Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
        body: Stack(
      children: [
        Column(
          children: [
            CustomImage(
              scale: 4,
              imageSrc: AppImages.singupImage,
              fit: BoxFit.fitWidth,
              height: size.height,
              width: size.width,
            ),
          ],
        ),
        Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
              child: Container(
                height: 400.h,
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20.r)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ///======== Login Or SignUp Text ========///
                      CustomText(
                        text: AppStrings.loginOrSignUp,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.neutral,
                        bottom: 5.h,
                      ),
                      CustomText(
                        text: AppStrings.loginOrSignUpTitle,
                        fontSize: 15.sp,
                        maxLines: 4,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w400,
                        color: AppColors.neutral03,
                      ),
                      SizedBox(height: 10.h,),
                      Column(
                        children: [
                          ///=========== signUpForFree Button ========///
                          CustomButton(
                            height: 45.h,
                            borderRadius: 30,
                            onTap: () {
                              Get.toNamed(AppRoutes.createSingUpScreen);
                            },
                            title: AppStrings.signUpForFree,
                            fillColor: AppColors.primary,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),

                          ///=========== Continue with Google Button ========///
                          GestureDetector(
                            onTap: (){
                              authController.signUpWithGoogle();
                            },
                            child: Container(
                              height: 45.h,
                              width: MediaQuery.sizeOf(context).width,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                border:
                                    Border.all(color: AppColors.primary, width: 1),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.r)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  CustomImage(
                                    imageSrc: AppIcons.goole4,
                                    height: 30.h,
                                    width: 30.w,
                                  ),
                                  CustomText(
                                    text: "Continue with Google",
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.neutral,
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h,),
                          ///=========== Continue with Apple Button ========///
                          GestureDetector(
                            onTap: (){
                              authController.signIn();
                            },
                            child: Container(
                              height: 45.h,
                              width: MediaQuery.sizeOf(context).width,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                border:
                                Border.all(color: AppColors.primary, width: 1),
                                borderRadius:
                                BorderRadius.all(Radius.circular(30.r)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  CustomImage(
                                    imageSrc: AppIcons.apple,
                                    height: 30.h,
                                    width: 30.w,
                                  ),
                                  CustomText(
                                    text: "Continue with Apple",
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.neutral,
                                  )
                                ],
                              ),
                            ),
                          ),
                           CustomButton(

                           onTap: () {
                             Get.toNamed(AppRoutes.loginScreen);
                           },
                           title: AppStrings.login,
                           fillColor: AppColors.white,
                           textColor: AppColors.neutral,
                         ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ))
      ],
    ));
  }
}
