// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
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
    required this.myImageUrl,
    required this.myFlagUrl,
    required this.myName,
    this.isRematch = false,
    this.opponetId,
    required this.varsityName,
    required this.rank,
  });

  final String myImageUrl;
  final String myFlagUrl;
  final String myName;
  final String varsityName;
  final String rank;

  final bool? isRematch;
  final String? opponetId;

  @override
  State<WaitForOpponentScreen> createState() => _PartnerScreenState();
}

class _PartnerScreenState extends State<WaitForOpponentScreen> {
  final OneVOneController quizController = Get.find<OneVOneController>();

  @override
  void initState() {
    getUserId();
    Future.delayed(Duration(seconds: 3), () async {
      if (widget.isRematch!) {
        quizController.playFriend1v1(
            isRematch: true, opponentId: widget.opponetId ?? '');
      } else {
        quizController.playFriend1v1();
      }
    });

    super.initState();
  }

  String? userId;

  getUserId() async {
    userId = await SharePrefsHelper.getString(AppConstants.userId);
    setState(() {});
  }

  // final FriendController friendController = Get.find<FriendController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          // Get.toNamed(AppRoutes.quizScreen);
        },
        child: Obx(() {
          return Stack(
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
                          imageUrl: widget.myImageUrl,
                          height: 120.h,
                          width: 120.w,
                          boxShape: BoxShape.circle,
                        ),

                        ///================== Flag Image ====================
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CustomNetworkImage(
                            imageUrl: widget.myFlagUrl,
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
                      // width: 170.w,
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
                              text: widget.myName,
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
                              text: widget.rank,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 0.h,
                    ),
                    // CustomText(
                    //   top: 10.h,
                    //   text: "University",
                    //   fontSize: 12.w,
                    //   fontWeight: FontWeight.w400,
                    //   color: AppColors.white,
                    // ),
                    SizedBox(
                      child: CustomText(
                        top: 10.h,
                        text: widget.varsityName,
                        fontSize: 12.w,
                        maxLines: 3,
                        fontWeight: FontWeight.w400,
                        color: AppColors.neutral,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 80.h,
                right: 40,
                child: Column(
                  children: [
                    //=============================== 1st Person =========================

                    if (quizController.quizModel.value.participantA?.fullName !=
                        null)
                      quizController.quizModel.value.participantB?.id == userId
                          ? Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: quizController.quizModel.value
                                                      .participantA?.image !=
                                                  null &&
                                              quizController
                                                  .quizModel
                                                  .value
                                                  .participantA!
                                                  .image!
                                                  .isNotEmpty
                                          ? "${quizController.quizModel.value.participantA?.image}"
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
                                        imageUrl: quizController
                                                .quizModel
                                                .value
                                                .participantA
                                                ?.country
                                                ?.flagUrl ??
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
                                  //  width: 170.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20.0, vertical: 5),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: quizController.quizModel.value
                                                  .participantA?.fullName ??
                                              "",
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
                                          text: quizController.quizModel.value
                                                  .participantA?.rank ??
                                              "New",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 00.h,
                                ),
                                // CustomText(
                                //   top: 10.h,
                                //   text: "University",
                                //   fontSize: 12.w,
                                //   fontWeight: FontWeight.w400,
                                //   color: AppColors.white,
                                // ),
                                SizedBox(
                                  child: CustomText(
                                    top: 10.h,
                                    text: quizController.quizModel.value
                                            .participantA?.university ??
                                        "",
                                    fontSize: 12.w,
                                    maxLines: 3,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.neutral,
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: quizController.quizModel.value
                                                      .participantB?.image !=
                                                  null &&
                                              quizController
                                                  .quizModel
                                                  .value
                                                  .participantB!
                                                  .image!
                                                  .isNotEmpty
                                          ? "${quizController.quizModel.value.participantB?.image}"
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
                                        imageUrl: quizController
                                                .quizModel
                                                .value
                                                .participantB
                                                ?.country
                                                ?.flagUrl ??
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
                                  //  width: 170.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20.0, vertical: 5),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: quizController.quizModel.value
                                                  .participantB?.fullName ??
                                              "",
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
                                          text: quizController.quizModel.value
                                                  .participantB?.rank ??
                                              "New",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 0.h,
                                ),
                                // CustomText(
                                //   top: 10.h,
                                //   text: "University",
                                //   fontSize: 12.w,
                                //   fontWeight: FontWeight.w400,
                                //   color: AppColors.white,
                                // ),
                                SizedBox(
                                  child: CustomText(
                                    top: 10.h,
                                    text: quizController.quizModel.value
                                            .participantB?.university ??
                                        "",
                                    fontSize: 12.w,
                                    maxLines: 3,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.neutral,
                                  ),
                                ),
                              ],
                            ),

                    //=============================== 2nd Person =========================

                    if (quizController.invitationModel.value.quiz?.participantB
                            ?.fullName !=
                        null)
                      quizController.invitationModel.value.quiz?.participantA
                                  ?.id ==
                              userId
                          ? Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: quizController
                                                      .invitationModel
                                                      .value
                                                      .quiz
                                                      ?.participantB
                                                      ?.image !=
                                                  null &&
                                              quizController
                                                  .invitationModel
                                                  .value
                                                  .quiz!
                                                  .participantB!
                                                  .image!
                                                  .isNotEmpty
                                          ? "${quizController.invitationModel.value.quiz?.participantB?.image}"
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
                                        imageUrl: quizController
                                                .invitationModel
                                                .value
                                                .quiz
                                                ?.participantB
                                                ?.country
                                                ?.flagUrl ??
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
                                  //  width: 170.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20.0, vertical: 5),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: quizController
                                                  .invitationModel
                                                  .value
                                                  .quiz
                                                  ?.participantB
                                                  ?.fullName ??
                                              "",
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
                                          text: quizController
                                                  .invitationModel
                                                  .value
                                                  .quiz
                                                  ?.participantB
                                                  ?.rank ??
                                              "New",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 0.h,
                                ),
                                // CustomText(
                                //   top: 10.h,
                                //   text: "University",
                                //   fontSize: 12.w,
                                //   fontWeight: FontWeight.w400,
                                //   color: AppColors.white,
                                // ),
                                SizedBox(
                                  child: CustomText(
                                    top: 10.h,
                                    text: quizController.invitationModel.value
                                            .quiz?.participantB?.university ??
                                        "",
                                    fontSize: 12.w,
                                    maxLines: 3,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.neutral,
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: quizController
                                                      .invitationModel
                                                      .value
                                                      .quiz
                                                      ?.participantA
                                                      ?.image !=
                                                  null &&
                                              quizController
                                                  .invitationModel
                                                  .value
                                                  .quiz!
                                                  .participantA!
                                                  .image!
                                                  .isNotEmpty
                                          ? "${quizController.invitationModel.value.quiz?.participantA?.image}"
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
                                        imageUrl: quizController
                                                .invitationModel
                                                .value
                                                .quiz
                                                ?.participantA
                                                ?.country
                                                ?.flagUrl ??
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
                                  // width: 170.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20.0, vertical: 5),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: quizController
                                                  .invitationModel
                                                  .value
                                                  .quiz
                                                  ?.participantA
                                                  ?.fullName ??
                                              "",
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
                                          text: quizController
                                                  .invitationModel
                                                  .value
                                                  .quiz
                                                  ?.participantA
                                                  ?.rank ??
                                              "New",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 0.h,
                                ),
                                // CustomText(
                                //   top: 10.h,
                                //   text: "University",
                                //   fontSize: 12.w,
                                //   fontWeight: FontWeight.w400,
                                //   color: AppColors.white,
                                // ),
                                SizedBox(
                                  child: CustomText(
                                    top: 10.h,
                                    text: quizController.invitationModel.value
                                            .quiz?.participantA?.university ??
                                        "",
                                    fontSize: 12.w,
                                    maxLines: 3,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.neutral,
                                  ),
                                ),
                              ],
                            ),

                    //==================================== Defolult ================================

                    if (quizController.quizModel.value.participantA?.fullName ==
                            null &&
                        quizController.invitationModel.value.quiz?.participantB
                                ?.fullName ==
                            null)
                      Column(
                        children: [
                          Image.asset(
                            AppImages.loading2,
                            // color: AppColors.red,
                          ),
                          Container(
                            alignment: Alignment.center,
                            height: 40,
                          //  width: 170.w,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                            ),
                            child: Padding(
                              padding:  EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.w),
                              child: CustomText(
                                text: 'Waiting for opponent...',
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
