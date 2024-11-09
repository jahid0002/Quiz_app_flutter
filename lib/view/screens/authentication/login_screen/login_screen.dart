// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 100,),
          child: Form(
            key: formKey,
            child: Obx(
              () {
                return Column(
                  children: [
                    Center(
                      child: CustomText(
                        textAlign: TextAlign.center,
                        text: AppStrings.welcomeBack,
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: AppColors.neutral,
                      ),
                    ),
                    Center(
                      child: CustomText(
                        textAlign: TextAlign.center,
                        text: AppStrings.letSignIn,
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                        bottom: 20.h,
                      ),
                    ),
                    ///================== Email Address ====================
                    CustomFormCard(
                        hintText: AppStrings.emailAddress,
                        title: AppStrings.emailAddress,
                        controller: authController.signInEmailController.value,
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return AppStrings.emailFieldCantBeEmpty;
                          }
                          return null;
                        },
                        ),
                    ///================== Email Address ====================
                    SizedBox(
                      child: CustomFormCard(
                          hintText: AppStrings.password,
                          title: AppStrings.password,
                          controller: authController.signInPasswordController.value,
                        validator: (value){
                          if (value == null || value.isEmpty) {
                            return AppStrings.passwordFieldCantBeEmpty;
                          } else if (value.length <8){
                            return AppStrings.enterThe8Character;
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: 10.h,),
                    ///================== Forgot Password ====================
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.forgetPassword);
                        },
                        child: CustomText(
                          text: AppStrings.forgotPassword,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    ///================== Login ====================
                   authController.signInLoading.value? CustomLoader() : CustomButton(
                      onTap: () {
                       if(formKey.currentState!.validate()){
                         authController.userLogin();
                       }
                      },
                      title: AppStrings.login,
                      fillColor: AppColors.primary,
                    ),
                    SizedBox(height: 80.h,),
                    ///================== Don't Have An Account ====================
                    CustomText(
                      text: AppStrings.dontHaveAnAccount,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.neutral03,
                      bottom: 20.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomImage(imageSrc: AppIcons.google3, height: 40,width: 40,),
                        SizedBox(width: 20.w,),
                        CustomImage(imageSrc: AppImages.appleICon,height: 40,width: 40,),
                      ],
                    ),
                    SizedBox(height: 20.h,),
                    ///================== Sing Up ====================
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.singUpScreen);
                      },
                      child: CustomText(
                        text: AppStrings.singUp,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                );
              }
            ),
          ),
        ),
      ),
    );
  }
}
