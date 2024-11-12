// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_controller/profile_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class UpdateProfileScreen extends StatelessWidget {
  UpdateProfileScreen({super.key});
  final ProfileController profileController = Get.find<ProfileController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.accountInformation),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Obx(
            (){
              return Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFormCard(
                      hintText: AppStrings.fullName,
                      title: AppStrings.fullName,
                      controller: profileController.fullNameController.value,
                      validator: (value) {
                        if (value!.isEmpty || value == null) {
                          return AppStrings.fieldCantBeEmpty;
                        }
                        return null;
                      },
                    ),

                    ///================== Country ====================
                    CustomFormCard(
                      prefixIcon: Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColors.neutral03,
                      ),
                      hintText: AppStrings.country,
                      title: AppStrings.country,
                      controller: profileController.countryController.value,
                      validator: (value) {
                        if (value!.isEmpty || value == null) {
                          return AppStrings.fieldCantBeEmpty;
                        }
                        return null;
                      },
                    ),

                    ///================== university ====================
                    CustomFormCard(
                        hintText: AppStrings.universityName,
                        title: AppStrings.university,
                      controller: profileController.universityController.value,
                      validator: (value) {
                        if (value!.isEmpty || value == null) {
                          return AppStrings.fieldCantBeEmpty;
                        }
                        return null;
                      },),

                    ///================== profession ====================
                    CustomFormCard(
                        hintText: AppStrings.profession,
                        title: AppStrings.profession,
                      controller: profileController.professionController.value,
                      validator: (value) {
                        if (value!.isEmpty || value == null) {
                          return AppStrings.fieldCantBeEmpty;
                        }
                        return null;
                      },),

                    SizedBox(
                      height: 80.h,
                    ),

                    ///================== update  Button ====================
                   profileController.updateLoading.value ? CustomLoader() : CustomButton(
                      onTap: () {
                        if(formKey.currentState!.validate()){
                          profileController.updateUserProfile();
                        }
                      },
                      title: AppStrings.save,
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
