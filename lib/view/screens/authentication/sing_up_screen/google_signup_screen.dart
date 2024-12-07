// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_popupmenu_button/custom_popupmenu_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GoogleSignupScreen extends StatelessWidget {
  GoogleSignupScreen(
      {super.key,
      required this.email,
      required this.token,
      required this.fullName});
  final AuthController authController = Get.find<AuthController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final String email;
  final String token;
  final String fullName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Obx(() {
            return Padding(
              padding: const EdgeInsets.only(
                  left: 20, right: 20, top: 80, bottom: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: CustomText(
                      textAlign: TextAlign.center,
                      text: AppStrings.joinMedroyale,
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: AppColors.neutral,
                    ),
                  ),
                  Center(
                    child: CustomText(
                      textAlign: TextAlign.center,
                      text: AppStrings.createAccountTitle,
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                      bottom: 20.h,
                    ),
                  ),

                  ///================== Full Name ====================
                  // CustomFormCard(
                  //   hintText: AppStrings.fullName,
                  //   title: AppStrings.fullName,
                  //   controller: authController.fullNameController.value,
                  //   validator: (value) {
                  //     if (value == null || value.isEmpty) {
                  //       return AppStrings.fieldCantBeEmpty;
                  //     }
                  //     return null;
                  //   },
                  // ),

                  ///================== Country ====================
                  Obx(() {
                    return CustomFormCard(
                        //  readOnly: true,
                        prefixIcon: authController.countryFlagUrl.isEmpty
                            ? null
                            : CustomNetworkImage(
                                imageUrl: authController.countryFlagUrl.value,
                                height: 20.w,
                                width: 50.w,
                                boxShape: BoxShape.circle,
                                //  borderRadius: BorderRadius.circular(70),
                              ),
                        hintText: AppStrings.countryname,
                        title: AppStrings.country,
                        controller: authController.countryController.value,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppStrings.fieldCantBeEmpty;
                          }
                          return null;
                        },
                        suffixIcon: CustomPopupmenuButton2(
                            onChanged: (value) {
                              authController.countryController.value.text =
                                  value.common ?? '';
                              authController.countrySortName.value =
                                  value.shortName ?? '';
                              authController.countryFlagUrl.value =
                                  value.flagUrl ?? '';
                              authController.countrySortName.refresh();
                              authController.countryFlagUrl.refresh();
                              debugPrint(
                                  "================>>> Country Sort Name ${authController.countrySortName.value}");
                            },
                            items: authController.countriesList));
                  }),

                  ///================== University ====================
                  CustomFormCard(
                    hintText: AppStrings.universityName,
                    title: AppStrings.university,
                    controller: authController.universityController.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.fieldCantBeEmpty;
                      }
                      return null;
                    },
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        authController.searchUnivercity();
                      } else {
                        authController.univercityList.clear();
                        authController.universityController.value.clear();
                        authController.univercityList.refresh();
                        authController.universityController.refresh();
                      }
                    },
                  ),
                  if (authController.univercityList.isNotEmpty &&
                      authController.universityController.value.text.isNotEmpty)
                    Container(
                      height: 80, // Adjust based on your UI design
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.black_60),
                      ),
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: BouncingScrollPhysics(),
                        itemCount: authController.univercityList.length,
                        itemBuilder: (context, index) {
                          final university =
                              authController.univercityList[index];
                          return GestureDetector(
                            onTap: () {
                              authController.universityController.value.text =
                                  university.name ?? '';
                              authController.univercityList.clear();
                              authController.universityController.refresh();
                              authController.univercityList.refresh();
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomText(
                                textAlign: TextAlign.start,
                                text: university.name ?? '',
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                color: AppColors.black,
                                fontSize: 10.w,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                  ///================== profession ====================
                  CustomFormCard(
                    hintText: AppStrings.profession,
                    title: AppStrings.profession,
                    controller: authController.professionController.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.fieldCantBeEmpty;
                      }
                      return null;
                    },
                  ),
                  CustomFormCard(
                    hintText: AppStrings.password,
                    title: AppStrings.password,
                    controller: authController.passwordController.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.fieldCantBeEmpty;
                      }
                      return null;
                    },
                  ),

                  ///================== Confirm Password ====================
                  CustomFormCard(
                    hintText: AppStrings.password,
                    title: AppStrings.confirmPassword,
                    controller: authController.confirmPasswordController.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.fieldCantBeEmpty;
                      } else if (value !=
                          authController.passwordController.value.text) {
                        return AppStrings.passwordNotMatch;
                      }
                      return null;
                    },
                  ),
                  // CustomFormCard(
                  //   hintText: AppStrings.hindEmail,
                  //   title: AppStrings.email,
                  //   controller: authController.emailController.value,
                  //   validator: (value) {
                  //     if (value == null || value.isEmpty) {
                  //       return AppStrings.fieldCantBeEmpty;
                  //     }
                  //     return null;
                  //   },
                  // ),

                  ///================== Password ====================
                  // CustomFormCard(
                  //   hintText: AppStrings.password,
                  //   title: AppStrings.password,
                  //   controller: authController.passwordController.value,
                  //   validator: (value) {
                  //     if (value == null || value.isEmpty) {
                  //       return AppStrings.fieldCantBeEmpty;
                  //     }
                  //     return null;
                  //   },
                  // ),

                  ///================== Confirm Password ====================
                  // CustomFormCard(
                  //   hintText: AppStrings.password,
                  //   title: AppStrings.confirmPassword,
                  //   controller: authController.passwordController.value,
                  //   validator: (value) {
                  //     if (value == null || value.isEmpty) {
                  //       return AppStrings.fieldCantBeEmpty;
                  //     }
                  //     return null;
                  //   },
                  // ),
                  // SizedBox(
                  //   height: 10.h,
                  // ),

                  ///================== Checkbox ====================
                  Row(
                    children: [
                      CustomText(
                        text: AppStrings.agreeWith,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.neutral,
                        right: 5.w,
                      ),
                      CustomText(
                        text: AppStrings.termsAndConditions,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.neutral03,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),

                  ///================== Sing Up Button ====================
                  authController.signUpLoading.value
                      ? CustomLoader()
                      : CustomButton(
                          onTap: () {
                            if (formKey.currentState!.validate()) {
                              authController.signUpWithSocial(
                                  email: email, token: token, name: fullName);
                            }
                          },
                          title: 'Update Information',
                          fillColor: AppColors.primary,
                        ),
                  SizedBox(
                    height: 15.h,
                  ),

                  ///================== Already Have An Account ====================
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     CustomText(
                  //       text: AppStrings.alreadyHaveAnAccount,
                  //       fontSize: 14,
                  //       fontWeight: FontWeight.w400,
                  //       color: AppColors.neutral,
                  //       right: 5.w,
                  //     ),
                  //     GestureDetector(
                  //       onTap: () {
                  //         Get.toNamed(AppRoutes.loginScreen);
                  //       },
                  //       child: CustomText(
                  //         text: AppStrings.singin,
                  //         fontSize: 16,
                  //         fontWeight: FontWeight.w600,
                  //         color: AppColors.primary,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
