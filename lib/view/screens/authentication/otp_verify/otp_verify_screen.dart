// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_pin_code/custom_pin_code.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OtpVerifyScreen extends StatelessWidget {
  final AuthModel authModel = Get.arguments;

  OtpVerifyScreen({super.key});
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Obx(() {
          return Column(
            children: [
              Stack(
                children: [
                  CustomImage(
                      width: MediaQuery.sizeOf(context).width,
                      fit: BoxFit.fitWidth,
                      imageSrc: AppImages.forgotImage),

                  ///============= appbar ============
                  CustomAppBar(appBarContent: AppStrings.otpVerify, onTap: () {
                    Get.offAllNamed(AppRoutes.loginScreen);
                  },),
                ],
              ),
              CustomText(
                text: AppStrings.otpTitle,
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: AppColors.neutral,
                maxLines: 2,
                top: 90.h,
                bottom: 30.h,
              ),

              ///================== Pin Code ====================
              CustomPinCode(controller: authController.otpController.value),
              SizedBox(
                height: 100.h,
              ),

              ///================== Resend Code Time ====================
              // CustomText(
              //   text: AppStrings.resendCode,
              //   fontSize: 18,
              //   fontWeight: FontWeight.w500,
              //   color: AppColors.neutral,
              //   bottom: 50.h,
              // ),

              ///================== confirm Button ====================
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: authController.validationLoading.value
                    ? CustomLoader()
                    : CustomButton(
                        onTap: () {
                          if (authController.otpController.value.text.isEmpty) {
                            showCustomSnackBar(AppStrings.fieldCantBeEmpty,
                                isError: true);
                            return;
                          } else {
                            authController.validation(
                              email: authModel.email,
                              screenName: authModel.screenName,
                            );
                          }
                        },
                        title: AppStrings.confirm,
                        fillColor: AppColors.primary,
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
