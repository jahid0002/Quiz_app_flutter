// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/1v1_screen/one_vs_one_controller/one_vs_one_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class WaitForOpponentScreen extends StatefulWidget {
  const WaitForOpponentScreen({
    super.key,
    this.myImageUrl,
    this.myFlagUrl,
    this.myName,
    this.isRematch = false,
    this.opponetId,
  });

  final String? myImageUrl;
  final String? myFlagUrl;
  final String? myName;

  final bool? isRematch;
  final String? opponetId;

  @override
  State<WaitForOpponentScreen> createState() => _PartnerScreenState();
}

class _PartnerScreenState extends State<WaitForOpponentScreen> {
  final OneVOneController quizController = Get.find<OneVOneController>();

  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () async {
      if (widget.isRematch!) {
        quizController.playFriend(
            isRematch: true, opponentId: widget.opponetId ?? '');
      } else {
        quizController.playFriend();
      }
    });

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
                        imageUrl: widget.myImageUrl ?? AppConstants.unkown,
                        height: 120.h,
                        width: 120.w,
                        boxShape: BoxShape.circle,
                      ),

                      ///================== Flag Image ====================
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CustomNetworkImage(
                          imageUrl: widget.myFlagUrl ?? AppConstants.bdFlag,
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
                    child: CustomText(
                      text: widget.myName ?? '',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ),
                  // CustomText(
                  //   top: 10.h,
                  //   text: "University",
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.w400,
                  //   color: AppColors.white,
                  // ),
                  // CustomText(
                  //   top: 10.h,
                  //   text: "King's College London",
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.w400,
                  //   color: AppColors.neutral,
                  // ),
                ],
              ),
            ),
            Positioned(
              bottom: 80.h,
              right: 40,
              child: Column(
                children: [
                  Image.asset(
                    AppImages.loading2,
                    // color: AppColors.red,
                  ),

                  // Stack(
                  //   children: [
                  //     ///================== Profile Image ====================
                  //     CustomNetworkImage(
                  //       imageUrl: widget.quizModel.participantB?.image !=
                  //                   null &&
                  //               widget.quizModel.participantB!.image!.isNotEmpty
                  //           ? "${widget.quizModel.participantB?.image}"
                  //           : AppConstants.unkown,
                  //       height: 120.h,
                  //       width: 120.w,
                  //       boxShape: BoxShape.circle,
                  //     ),

                  //     ///================== Flag Image ====================
                  //     Positioned(
                  //       bottom: 0,
                  //       right: 0,
                  //       child: CustomNetworkImage(
                  //         imageUrl: widget.quizModel.participantB?.country?.flagUrl ?? AppConstants.bdFlag,
                  //         height: 40.h,
                  //         width: 40.w,
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  // Image.asset(
                  //   AppImages.loading,
                  //   width: 100.w,
                  //   height: 100.h,
                  // ),
                  Container(
                    alignment: Alignment.center,
                    height: 40,
                    width: 170.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: CustomText(
                      text: 'Loading...',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),

                  // CustomText(
                  //   top: 10.h,
                  //   text: "University",
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.w400,
                  //   color: AppColors.white,
                  // ),
                  // CustomText(
                  //   top: 10.h,
                  //   text: "King's College London",
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.w400,
                  //   color: AppColors.neutral,
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
