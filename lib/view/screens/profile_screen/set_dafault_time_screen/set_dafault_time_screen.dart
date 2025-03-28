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

// ignore: must_be_immutable
class SetDafaultTimeScreen extends StatelessWidget {
  SetDafaultTimeScreen({super.key});
  ProfileController profileController = Get.find<ProfileController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(
        appBarContent: AppStrings.reviewModeSettingsName,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Form(
              key: formKey,
              child: Obx(() {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ..._buildIntervalCards(),
                    SizedBox(height: 50.h),
                    profileController.reviewModeLoading.value
                        ? CustomLoader()
                        : CustomButton(
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                profileController.updateReviewMode();
                              }
                            },
                            title: AppStrings.update,
                            fillColor: AppColors.primary,
                          ),
                  ],
                );
              })),
        ),
      ),
    );
  }

  List<Widget> _buildIntervalCards() {
    final intervals = [
      profileController.set1Controller.value,
      profileController.set2Controller.value,
      profileController.set3Controller.value,
      profileController.set4Controller.value,
      profileController.set5Controller.value,
      profileController.set6Controller.value,
      profileController.set7Controller.value,
    ];

    return List.generate(intervals.length, (index) {
      return CustomFormCard(
        keyboardType: TextInputType.number,
        hintText: AppStrings.ex7d,
        title: "Set ${index + 1}th interval time",
        controller: intervals[index],
        validator: (value) {
          if (value!.isEmpty) {
            return AppStrings.fieldCantBeEmpty;
          } else {
            profileController.setvalue(value: value, index: index);

            //  intervalsValues[index] = double.parse(value);
          }
          return null;
        },
      );
    });
  }
}
