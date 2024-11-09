// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/settings_screen/inner_widget/custom_setting_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.settings),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: AppStrings.account,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.white,
                bottom: 20.h,
              ),
        
              ///============== Update Profile Name ================
              CustomSettingContainer(
                onTap: (){
                  Get.toNamed(AppRoutes.updateProfileScreen);
                },
                imageSrc: AppIcons.personContainer,
                name: AppStrings.updateProfile,
                title: AppStrings.updateProfileTitle,
              ),
              ///============== Change Password  Name ================
              CustomSettingContainer(
                onTap: (){
                  Get.toNamed(AppRoutes.changePasswordProfile);
                },
                imageSrc: AppIcons.lockContainer,
                name: AppStrings.changePassword,
                title: AppStrings.changePasswordTitle,
              ),
              ///============== reviewModeSettings  Name ================
              CustomSettingContainer(
                onTap: (){
                  Get.toNamed(AppRoutes.setDafaultTimeScreen);
                },
                imageSrc: AppIcons.timeContainer,
                name: AppStrings.reviewModeSettings,
                title: AppStrings.reviewModeSettingsTitle,
              ),
              ///============== privacyPolicy  Name ================
              CustomSettingContainer(
                onTap: (){
                  Get.toNamed(AppRoutes.privacyPolicyScreen);
                },
                imageSrc: AppIcons.privacyContainer,
                name: AppStrings.privacyPolicy,
                title: AppStrings.reviewModeSettingsTitle,
              ),
              ///============== privacyPolicy  Name ================
              CustomSettingContainer(
                onTap: (){
                  Get.toNamed(AppRoutes.termsConditionScreen);
                },
                imageSrc: AppIcons.termsContainer,
                name: AppStrings.termsOfServices,
                title: AppStrings.reviewModeSettingsTitle,
              ),
              SizedBox(height: 70.h,),
              CustomButton(
                onTap: (){},title: AppStrings.logout,)
            ],
          ),
        ),
      ),
    );
  }
}
