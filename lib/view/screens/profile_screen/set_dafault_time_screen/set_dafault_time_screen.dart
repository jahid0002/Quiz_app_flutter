// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/general_error.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_controller/profile_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
// ignore: must_be_immutable
class SetDafaultTimeScreen extends StatelessWidget {
   SetDafaultTimeScreen({super.key});
  ProfileController profileController =Get.find<ProfileController>();
   final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.reviewModeSettingsName),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Form(
            key: formKey,
            child: Obx(
              () {
                switch (profileController.rxReviewModeStatus.value) {
                  case Status.loading:
                    return Center(
                      child: CustomLoader(),
                    );
                  case Status.internetError:
                    return Center(
                      child: CustomLoader(),
                    );
                  case Status.error:
                    return GeneralErrorScreen(
                        onTap: () =>
                            profileController.getReviewMode());
                  case Status.completed:
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        ///================== interval ====================
                        CustomFormCard(
                          hintText: AppStrings.ex7d,
                          title: "Set 1st interval time",
                          controller:
                          profileController.set1Controller.value,
                          validator: (value) {
                            if (value!.isEmpty || value == null) {
                              return AppStrings.fieldCantBeEmpty;
                            }
                            return null;
                          },
                        ),

                        ///================== interval ====================
                        CustomFormCard(
                          hintText: AppStrings.ex7d,
                          title: "Set 2nd interval time",
                          controller:
                          profileController.set2Controller.value,
                          validator: (value) {
                            if (value!.isEmpty || value == null) {
                              return AppStrings.fieldCantBeEmpty;
                            }
                            return null;
                          },
                        ),

                        ///================== interval ====================
                        CustomFormCard(
                          hintText: AppStrings.ex7d,
                          title: "Set 3rd interval time",
                          controller:
                          profileController.set3Controller.value,
                          validator: (value) {
                            if (value!.isEmpty || value == null) {
                              return AppStrings.fieldCantBeEmpty;
                            }
                            return null;
                          },
                        ),

                        ///================== interval ====================
                        CustomFormCard(
                          hintText: AppStrings.ex7d,
                          title: "Set 4th interval time",
                          controller:
                          profileController.set4Controller.value,
                          validator: (value) {
                            if (value!.isEmpty || value == null) {
                              return AppStrings.fieldCantBeEmpty;
                            }
                            return null;
                          },
                        ),

                        ///================== interval ====================
                        CustomFormCard(
                          hintText: AppStrings.ex7d,
                          title: "Set 5th interval time",
                          controller:
                          profileController.set5Controller.value,
                          validator: (value) {
                            if (value!.isEmpty || value == null) {
                              return AppStrings.fieldCantBeEmpty;
                            }
                            return null;
                          },
                        ),

                        ///================== interval ====================
                        CustomFormCard(
                          hintText: AppStrings.ex7d,
                          title: "Set 6th interval time",
                          controller:
                          profileController.set6Controller.value,
                          validator: (value) {
                            if (value!.isEmpty || value == null) {
                              return AppStrings.fieldCantBeEmpty;
                            }
                            return null;
                          },
                        ),
                        CustomFormCard(
                          keyboardType: TextInputType.number,
                          hintText: AppStrings.ex7d,
                          title: "Set 7th interval time",
                          controller:
                          profileController.set7Controller.value,
                          validator: (value) {
                            if (value!.isEmpty || value == null) {
                              return AppStrings.fieldCantBeEmpty;
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: 50.h,),

                        ///================== update  Button ====================
                        profileController.reviewModeLoading.value
                            ? CustomLoader()
                            : CustomButton(
                          onTap: () {
                            if (formKey.currentState!.validate()) {
                              //profileController.reviewModeLoading();
                            }
                          },
                          title: AppStrings.update,
                          fillColor: AppColors.primary,
                        ),
                      ],
                    );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
