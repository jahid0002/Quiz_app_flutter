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
import 'package:flutter_project_quiz_app/view/screens/profile_screen/terms_condition_screen/terms_condition_controller/terms_condition_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class TermsConditionScreen extends StatelessWidget {
  TermsConditionScreen({super.key});
  final TermsConditionController termsConditionController =Get.find<TermsConditionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BlackTextAppbar(appBarContent: AppStrings.termsCondition),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Obx(
           () {
                switch (termsConditionController.rxRequestStatus.value) {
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
                            termsConditionController.getTermsCondition());
                  case Status.completed:
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: AppStrings.termsCondition,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          bottom: 30.h,
                        ),
                        CustomText(
                          text: termsConditionController
                              .termsModel
                              .value
                              .termsCondition ??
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
              }, ),
        ),
      ),
    );
  }
}
