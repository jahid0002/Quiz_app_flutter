// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_controller/profile_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class ChangePasswordProfile extends StatelessWidget {
  ChangePasswordProfile({super.key});
  final ProfileController profileController =Get.find<ProfileController>();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.createNewPassword),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Obx(
          () {
              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFormCard(
                        prefixIcon: Icon(Icons.lock_outline,color: AppColors.neutral03,),
                        hintText: AppStrings.oldPassword,
                        title: AppStrings.oldPassword,
                        isPassword: true,
                        controller: profileController.oldPasswordController.value,
                        validator: (value) {
                          if (value== null || value.isEmpty) {
                            return AppStrings.passwordFieldCantBeEmpty;
                          }
                          else if (value.length <8){
                            return AppStrings.enterThe8Character;
                          }
                          else if(value != profileController.oldPasswordController.value.text){
                            return AppStrings.passwordNotMatch;
                          }
                          return null;
                        }),
                    SizedBox(width: 5.w,),
                    ///================== newPassword ====================
                    CustomFormCard(
                        prefixIcon: Icon(Icons.lock_outline,color: AppColors.neutral03,),
                        hintText: AppStrings.newPassword,
                        title: AppStrings.newPassword,
                        isPassword: true,
                        controller: profileController.newPasswordController.value,
                        validator: (value) {
                          if (value== null || value.isEmpty) {
                            return AppStrings.passwordFieldCantBeEmpty;
                          }
                          else if (value.length <8){
                            return AppStrings.enterThe8Character;
                          }
                          else if(value != profileController.newPasswordController.value.text){
                            return AppStrings.passwordNotMatch;
                          }
                          return null;
                        }),

                    ///================== confirmPassword ====================
                    CustomFormCard(
                        prefixIcon: Icon(Icons.lock_outline,color: AppColors.neutral03,),
                        hintText: AppStrings.confirmPassword,
                        title: AppStrings.confirmPassword,
                        isPassword: true,
                        controller: profileController.confirmPasswordController.value,
                        validator: (value) {
                          if (value== null || value.isEmpty) {
                            return AppStrings.passwordFieldCantBeEmpty;
                          }
                          else if (value.length <8){
                            return AppStrings.enterThe8Character;
                          }
                          else if(value != profileController.newPasswordController.value.text){
                            return AppStrings.passwordNotMatch;
                          }
                          return null;
                        }),

                    SizedBox(height: 50.h,),
                    ///================== update  Button ====================
                    profileController.createPasswordLoading.value ? CustomLoader() : CustomButton(
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          profileController.createNewPassword();
                        }
                      },
                      title: AppStrings.confirm,
                      fillColor: AppColors.primary,
                    ),
                  ],
                ),
              );
            }
          ),
        ),
      ),
    );
  }
}
