// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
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
                onTap: () {
                  Get.toNamed(AppRoutes.updateProfileScreen);
                },
                imageSrc: AppIcons.personContainer,
                name: AppStrings.updateProfile,
                title: AppStrings.updateProfileTitle,
              ),

              ///============== Change Password  Name ================
              CustomSettingContainer(
                onTap: () {
                  Get.toNamed(AppRoutes.changePasswordProfile);
                },
                imageSrc: AppIcons.lockContainer,
                name: AppStrings.changePassword,
                title: AppStrings.changePasswordTitle,
              ),

              ///============== reviewModeSettings  Name ================
              CustomSettingContainer(
                onTap: () {
                  Get.toNamed(AppRoutes.setDafaultTimeScreen);
                },
                imageSrc: AppIcons.timeContainer,
                name: AppStrings.reviewModeSettings,
                title: AppStrings.reviewModeSettingsTitle,
              ),

              ///============== privacyPolicy  Name ================
              CustomSettingContainer(
                onTap: () {
                  Get.toNamed(AppRoutes.privacyPolicyScreen);
                },
                imageSrc: AppIcons.privacyContainer,
                name: AppStrings.privacyPolicy,
                title: AppStrings.reviewModeSettingsTitle,
              ),

              ///============== privacyPolicy  Name ================
              CustomSettingContainer(
                onTap: () {
                  Get.toNamed(AppRoutes.termsConditionScreen);
                },
                imageSrc: AppIcons.termsContainer,
                name: AppStrings.termsOfServices,
                title: AppStrings.reviewModeSettingsTitle,
              ),
              SizedBox(
                height: 70.h,
              ),
              CustomButton(
                onTap: () {
                  confirmUserOffline();
                },
                title: AppStrings.logout,
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> confirmUserOffline() async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    if (userId.isEmpty) return;
    try {
      var body = {"isActive": false};

      var response = await ApiClient.patchData(
          ApiUrl.exitUser(userId: userId), jsonEncode(body));

      if (response.statusCode == 200) {
        debugPrint("User offline confirmed successfully"); 
        showCustomSnackBar('Logged out successfully', isError: false); 


         
        SharePrefsHelper.remove(AppConstants.bearerToken);
        SharePrefsHelper.remove(AppConstants.userId);
        Get.offAllNamed(AppRoutes.loginScreen);
      }
    } catch (e) {
      debugPrint("Failed to confirm user offline: $e");
    }
  }
}
