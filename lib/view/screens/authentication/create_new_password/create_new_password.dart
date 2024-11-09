// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CreateNewPassword extends StatelessWidget {
  CreateNewPassword({super.key});
  final AuthController authController =Get.find<AuthController>();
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
                      CustomAppBar(appBarContent: AppStrings.createNewPassword),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 50,
                    ),
                    child: Column(
                      children: [
                        ///================== enterYourNewPassword ====================
                        CustomFormCard(
                          isPassword: true,
                            hintText: AppStrings.enterYourNewPassword,
                            title: AppStrings.enterYourNewPassword,
                            controller: authController.resetNewPasswordController.value,
                          validator: (value) {
                            if(value == null || value.isEmpty) {
                              return AppStrings.passwordFieldCantBeEmpty;
                            } else if(value.length < 8) {
                              return AppStrings.enterThe8Character;
                            }
                            return null;
                          },
                        ),

                        ///================== enterYourNewPassword ====================
                        CustomFormCard(
                            isPassword: true,
                            hintText: AppStrings.confirmYourNewPassword,
                            title: AppStrings.confirmYourNewPassword,
                            controller: authController.resetConfirmPasswordController.value,
                          validator: (value) {
                            if (value== null || value.isEmpty) {
                              return AppStrings.passwordFieldCantBeEmpty;
                            }
                            else if (value.length <8){
                              return AppStrings.enterThe8Character;
                            }
                            else if(value != authController.resetNewPasswordController.value.text){
                              return AppStrings.passwordNotMatch;
                            }
                            return null;
                          }

                        ),
                       SizedBox(height: 40.h,),
                        ///================== confirm ====================
                        authController.resetPasswordLoading.value ? CustomLoader() : CustomButton(
                          onTap: () {
                            if (formKey.currentState!.validate()) {
                              authController.resetPassword();
                            }
                          },
                          title: AppStrings.confirm,
                          fillColor: AppColors.primary,
                        ),
                      ],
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
