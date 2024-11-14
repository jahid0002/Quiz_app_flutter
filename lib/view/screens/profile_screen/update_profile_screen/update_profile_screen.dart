// ignore_for_file: prefer_const_constructors

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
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
          child: Obx(() {
            return Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            Center(
                                child: Container(
                                    width: 130,
                                    height: 130,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(70),
                                      border: Border.all(
                                          width: 3, color: AppColors.primary),
                                      boxShadow: [
                                        BoxShadow(
                                          spreadRadius: 2,
                                          blurRadius: 10,
                                          color: AppColors.white.withOpacity(0.1),
                                        ),
                                      ],
                                    ),
                                    child: Stack(
                                      fit: StackFit.loose,
                                      clipBehavior: Clip.none,
                                      children: [
                                        profileController.profileImage.value ==
                                                null
                                            ? CustomNetworkImage(
                                                imageUrl: profileController
                                                            .profileModel
                                                            .value
                                                            .userId ==
                                                        null
                                                    ? AppConstants.profileImage
                                                    : profileController
                                                            .profileModel
                                                            .value
                                                            .image!
                                                            .isEmpty
                                                        ? AppConstants.profileImage
                                                        : "${ApiUrl.imageUrl}${profileController.profileModel.value.userId}",
                                                height: 130,
                                                width: 130,
                                                boxShape: BoxShape.circle,
                                              )
                                            : Container(
                                                width: 130,
                                                height: 130,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    image: DecorationImage(
                                                      image: FileImage(
                                                        File(
                                                          profileController
                                                              .profileImage
                                                              .value!
                                                              .path,
                                                        ),
                                                      ),
                                                      fit: BoxFit.fill,
                                                    )),
                                              ),
                                        Positioned(
                                          bottom: 5,
                                          right: 0,
                                          child: GestureDetector(
                                            onTap: () async {
                                              profileController.getFileImage();
                                            },
                                            child: Container(
                                              height: 30,
                                              width: 30,
                                              decoration: BoxDecoration(
                                                  color: AppColors.primary,
                                                  shape: BoxShape.circle),
                                              child: const Icon(
                                                Icons.camera_alt,
                                                size: 18,
                                                color: AppColors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ))),

                            CustomFormCard(
                              hintText: AppStrings.fullName,
                              title: AppStrings.fullName,
                              controller:
                                  profileController.fullNameController.value,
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
                              controller:
                                  profileController.countryController.value,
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
                              controller:
                                  profileController.universityController.value,
                              validator: (value) {
                                if (value!.isEmpty || value == null) {
                                  return AppStrings.fieldCantBeEmpty;
                                }
                                return null;
                              },
                            ),

                            ///================== profession ====================
                            CustomFormCard(
                              hintText: AppStrings.profession,
                              title: AppStrings.profession,
                              controller:
                                  profileController.professionController.value,
                              validator: (value) {
                                if (value!.isEmpty || value == null) {
                                  return AppStrings.fieldCantBeEmpty;
                                }
                                return null;
                              },
                            ),

                            SizedBox(
                              height: 20.h,
                            ),

                            ///================== update  Button ====================
                            profileController.updateLoading.value
                                ? CustomLoader()
                                : CustomButton(
                                    onTap: () {
                                      if (formKey.currentState!.validate()) {
                                        profileController.updateUserProfile();
                                      }
                                    },
                                    title: AppStrings.save,
                                  ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
