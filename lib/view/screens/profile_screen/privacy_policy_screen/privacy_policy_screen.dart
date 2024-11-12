// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/appbar_custom_text/black_text_appbar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/general_error.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/privacy_policy_screen/privacy_controller/privacy_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  PrivacyPolicyScreen({super.key});
  final PrivacyController privacyController = Get.find<PrivacyController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.privacyPolicy),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Obx(
            () {
              switch (privacyController.rxRequestStatus.value) {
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
                      onTap: () => privacyController.getPrivacyPolicy());
                case Status.completed:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: AppStrings.privacyPolicy,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                        bottom: 30.h,
                      ),
                      CustomText(
                        text: privacyController
                            .privacyModel
                            .value
                            .privacyPolicy ??
                            "mehedi",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.neutral03,
                        bottom: 30.h,
                        maxLines: 10,
                        textAlign: TextAlign.start,
                      ),
                      CustomText(
                        text: AppStrings.privacyPolicyTitle1,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.neutral03,
                        bottom: 10.h,
                        maxLines: 10,
                        textAlign: TextAlign.start,
                      ),
                    ],
                  );
              }
            },
          ),
        ),
      ),
    );
  }
}
