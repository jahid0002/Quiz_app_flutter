// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ForgetPassword extends StatelessWidget {
   ForgetPassword({super.key});
  final AuthController authController = Get.find<AuthController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Obx(
            () {
              return Column(
                children: [
                  Stack(
                    children: [
                      CustomImage(
                          width: MediaQuery.sizeOf(context).width,
                          fit: BoxFit.fitWidth,
                          imageSrc: AppImages.forgotImage),

                      ///============= appbar ============
                      CustomAppBar(appBarContent: AppStrings.forgotPasswordName),
                    ],
                  ),
                  CustomText(
                    text: AppStrings.forgotPasswordTitle,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.neutral,
                    maxLines: 2,
                    top: 50.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 50),
                    child: Container(
                      padding: EdgeInsets.all(15.h),
                      //height: 128.h,
                      width: MediaQuery.sizeOf(context).width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.white,
                        border: Border.all(color: AppColors.neutral03, width: 1),
                      ),
                      child: Row(
                        children: [
                          CustomImage(
                            imageSrc: AppIcons.emailicon,
                            height: 80.h,
                            width: 80.h,
                          ),
                          SizedBox(
                            width: 10.w,
                          ),

                          ///================== Email Address ====================
                          Expanded(
                            child: CustomFormCard(
                                hintText: AppStrings.emailAddress,
                                title: AppStrings.emailAddress,
                                controller: authController.forgetEmailController.value,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppStrings.emailFieldCantBeEmpty;
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 50.h,),
                  ///================== Login ====================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: authController.forgetPasswordLoading.value?CustomLoader() :
                    CustomButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          authController.forgetPassword(isForgot: true, email: authController.forgetEmailController.value.text);
                        }
                       // Get.toNamed(AppRoutes.otpVerifyScreen);
                      },
                      title: AppStrings.verify,
                      fillColor: AppColors.primary,
                    ),
                  ),
                ],
              );
            }
          ),
        ),
      ),
    );
  }
}
