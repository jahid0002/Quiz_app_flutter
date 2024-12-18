// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_model/quiz_model.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class PartnerScreen extends StatefulWidget {
  const PartnerScreen({super.key, required this.quizModel});

  final QuizModel quizModel;

  @override
  State<PartnerScreen> createState() => _PartnerScreenState();
}

class _PartnerScreenState extends State<PartnerScreen> {
  final QuizController quizController = Get.find<QuizController>();

  @override
  void initState() {
    quizController.onReady();
    super.initState();
  }

  // final FriendController friendController = Get.find<FriendController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          // Get.toNamed(AppRoutes.quizScreen);
        },
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: SvgPicture.asset(
                AppImages.partnerImage,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 80.h,
              left: 40,
              child: Column(
                children: [
                  Stack(
                    children: [
                      ///================== Profile Image ====================
                      CustomNetworkImage(
                        imageUrl: widget.quizModel.participantA?.image !=
                                    null &&
                                widget.quizModel.participantA!.image!.isNotEmpty
                            ? "${widget.quizModel.participantA?.image}"
                            : AppConstants.unkown,
                        height: 120.h,
                        width: 120.w,
                        boxShape: BoxShape.circle,
                      ),

                      ///================== Flag Image ====================
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CustomNetworkImage(
                          imageUrl:
                              widget.quizModel.participantA?.country?.flagUrl ??
                                  AppConstants.bdFlag,
                          height: 40.h,
                          width: 40.w,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Container(
                    alignment: Alignment.center,
                    height: 40,
                    width: 170.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: widget.quizModel.participantA?.fullName ?? '',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                          SizedBox(
                            width: 15.w,
                          ),
                          Container(
                            height: 20.h,
                            width: 1,
                            color: AppColors.white,
                          ),
                          SizedBox(
                            width: 15.w,
                          ),
                          CustomText(
                            text: widget.quizModel.participantA?.rank ?? '',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ],
                      ),
                    ),

                    //  CustomText(
                    //   text: widget.quizModel.participantA?.fullName ?? '',
                    //   fontSize: 14,
                    //   fontWeight: FontWeight.w500,
                    //   color: AppColors.white,
                    // ),
                  ),
                  // CustomText(
                  //   top: 10.h,
                  //   text: "University",
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.w400,
                  //   color: AppColors.white,
                  // ),
                  CustomText(
                    top: 10.h,
                    text: widget.quizModel.participantA?.university ?? '',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.neutral,
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 80.h,
              right: 40,
              child: Column(
                children: [
                  Stack(
                    children: [
                      ///================== Profile Image ====================
                      CustomNetworkImage(
                        imageUrl: widget.quizModel.participantB?.image !=
                                    null &&
                                widget.quizModel.participantB!.image!.isNotEmpty
                            ? "${widget.quizModel.participantB?.image}"
                            : AppConstants.unkown,
                        height: 120.h,
                        width: 120.w,
                        boxShape: BoxShape.circle,
                      ),

                      ///================== Flag Image ====================
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CustomNetworkImage(
                          imageUrl:
                              widget.quizModel.participantB?.country?.flagUrl ??
                                  AppConstants.bdFlag,
                          height: 40.h,
                          width: 40.w,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Container(
                    alignment: Alignment.center,
                    height: 40,
                    width: 170.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: widget.quizModel.participantB?.fullName ?? '',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                          SizedBox(
                            width: 15.w,
                          ),
                          Container(
                            height: 20.h,
                            width: 1,
                            color: AppColors.white,
                          ),
                          SizedBox(
                            width: 15.w,
                          ),
                          CustomText(
                            text: widget.quizModel.participantB?.rank ?? '',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // CustomText(
                  //   top: 10.h,
                  //   text: "University",
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.w400,
                  //   color: AppColors.white,
                  // ),
                  CustomText(
                    top: 10.h,
                    text: widget.quizModel.participantB?.university ?? '',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.neutral,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
