// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/1v1_screen/one_vs_one_controller/one_vs_one_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/1v1_screen/wait_for_opponent_screen/wait_for_opponent_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_model/quiz_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class OneVOneSuccessScreen extends StatefulWidget {
  const OneVOneSuccessScreen({super.key, required this.finalResultModel});

  final FinalResultModel finalResultModel;

  @override
  State<OneVOneSuccessScreen> createState() => _QuizSuccessState();
}

class _QuizSuccessState extends State<OneVOneSuccessScreen> {
  final OneVOneController oneVOneController = Get.find<OneVOneController>();

  final double imageSize = 80;

  @override
  void initState() {
    oneVOneController.datachanges();
    oneVOneController.reMatchStart();
    oneVOneController.backToHomeActionListen();
    getUserId();
    super.initState();
  }

  String? userId;

  getUserId() async {
    userId = await SharePrefsHelper.getString(AppConstants.userId);
    setState(() {
      debugPrint("=========User Id ==========================>$userId");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (oneVOneController
              .quizModelSuccessScreen.value.participantA?.fullName !=
          null) {
        //=============== Retrun Participent A =================
        return buldParticipantA(context);
      } else {
        //=============== Retrun Participent B =================
        return buldParticipantB(context);
      }
    });
  }

  //======================== Retrun Participent A =================
  Widget buldParticipantA(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: SvgPicture.asset(
              AppImages.quizImage,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                top: 80.h,
                left: 0,
                right: 0,
              ),
              child: Column(
                children: [
                  //================================= Start =================================
                  oneVOneController
                              .quizModelSuccessScreen.value.participantB?.id ==
                          userId
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ///================== 1st Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: oneVOneController
                                              .quizModelSuccessScreen
                                              .value
                                              .participantB
                                              ?.image ??
                                          AppConstants.unkown,
                                      height: imageSize.h,
                                      width: imageSize.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: oneVOneController
                                                .quizModelSuccessScreen
                                                .value
                                                .participantB
                                                ?.country
                                                ?.flagUrl ??
                                            AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  height: 35,
                                  // width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.0.w, horizontal: 15.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: oneVOneController
                                                  .quizModelSuccessScreen
                                                  .value
                                                  .participantB
                                                  ?.fullName ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        Container(
                                          height: 15.h,
                                          width: 2.w,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomText(
                                          text: oneVOneController
                                                  .quizModelSuccessScreen
                                                  .value
                                                  .participantB
                                                  ?.rank ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                ), 
                                 SizedBox( 
                                  width: 130.w,
                                   child: CustomText(
                                    top: 5.h,
                                    text: oneVOneController.quizModelSuccessScreen
                                            .value.participantB?.university ??
                                        '',
                                    fontSize: 12, 
                                    maxLines: 4,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                                                   ),
                                 ),
                                // CustomText(
                                //   top: 5.h,
                                //   text: oneVOneController.quizModelSuccessScreen
                                //           .value.participantB?.university ??
                                //       '',
                                //   fontSize: 12,
                                //   fontWeight: FontWeight.w400,
                                //   color: AppColors.white,
                                // ),
                                CustomText(
                                  top: 5.h,
                                  text:
                                      "${widget.finalResultModel.playerScore ?? 0}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),

                            ///================== VS Icon ====================
                          Column(
                              children: [ 
                                SizedBox(height: 60.h),
                                Center(child: CustomImage(imageSrc: AppIcons.vsIcon)),
                              ],
                            ),

                            ///================== 2nd Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: oneVOneController
                                              .quizModelSuccessScreen
                                              .value
                                              .participantA
                                              ?.image ??
                                          AppConstants.unkown,
                                      height: imageSize.h,
                                      width: imageSize.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: oneVOneController
                                                .quizModelSuccessScreen
                                                .value
                                                .participantA
                                                ?.country
                                                ?.flagUrl ??
                                            AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  height: 35,
                                  // width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child:  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.0.w, horizontal: 15.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: oneVOneController
                                                  .quizModelSuccessScreen
                                                  .value
                                                  .participantA
                                                  ?.fullName ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        Container(
                                          height: 15.h,
                                          width: 2.w,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomText(
                                          text: oneVOneController
                                                  .quizModelSuccessScreen
                                                  .value
                                                  .participantA
                                                  ?.rank ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  
                                  // Center(
                                  //   child: Padding(
                                  //     padding: EdgeInsets.all(5.0.w),
                                  //     child: CustomText(
                                  //       text: oneVOneController
                                  //               .quizModelSuccessScreen
                                  //               .value
                                  //               .participantA
                                  //               ?.fullName ??
                                  //           '',
                                  //       fontSize: 14,
                                  //       fontWeight: FontWeight.w600,
                                  //       color: AppColors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                ), 
                                 SizedBox( 
                                  width: 130.w,
                                   child: CustomText(
                                    top: 5.h,
                                    text: oneVOneController.quizModelSuccessScreen
                                            .value.participantA?.university ??
                                        '',
                                    fontSize: 12, 
                                    maxLines: 4,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                                                   ),
                                 ),
                                CustomText(
                                  top: 10.h,
                                  text:
                                      "${widget.finalResultModel.opponentScore ?? 0}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ///================== 1st Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: oneVOneController
                                              .quizModelSuccessScreen
                                              .value
                                              .participantA
                                              ?.image ??
                                          AppConstants.unkown,
                                      height: imageSize.h,
                                      width: imageSize.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: oneVOneController
                                                .quizModelSuccessScreen
                                                .value
                                                .participantA
                                                ?.country
                                                ?.flagUrl ??
                                            AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  height: 35,
                                  // width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child:  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.0.w, horizontal: 15.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: oneVOneController
                                                  .quizModelSuccessScreen
                                                  .value
                                                  .participantA
                                                  ?.fullName ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        Container(
                                          height: 15.h,
                                          width: 2.w,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomText(
                                          text: oneVOneController
                                                  .quizModelSuccessScreen
                                                  .value
                                                  .participantA
                                                  ?.rank ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  
                                  
                                  //  Center(
                                  //   child: Padding(
                                  //     padding: EdgeInsets.all(5.0.w),
                                  //     child: CustomText(
                                  //       text: oneVOneController
                                  //               .quizModelSuccessScreen
                                  //               .value
                                  //               .participantA
                                  //               ?.fullName ??
                                  //           '',
                                  //       fontSize: 14,
                                  //       fontWeight: FontWeight.w600,
                                  //       color: AppColors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                ), 
                                 SizedBox( 
                                  width: 130.w,
                                   child: CustomText(
                                    top: 5.h,
                                    text: oneVOneController.quizModelSuccessScreen
                                            .value.participantA?.university ??
                                        '',
                                    fontSize: 12, 
                                    maxLines: 4,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                                                   ),
                                 ),
                                CustomText(
                                  top: 10.h,
                                  text:
                                      "${widget.finalResultModel.playerScore ?? 0}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),

                            ///================== VS Icon ====================
                           Column(
                              children: [ 
                                SizedBox(height: 60.h),
                                Center(child: CustomImage(imageSrc: AppIcons.vsIcon)),
                              ],
                            ),

                            ///================== 2nd Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: oneVOneController
                                              .quizModelSuccessScreen
                                              .value
                                              .participantB
                                              ?.image ??
                                          AppConstants.unkown,
                                      height: imageSize.h,
                                      width: imageSize.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: oneVOneController
                                                .quizModelSuccessScreen
                                                .value
                                                .participantB
                                                ?.country
                                                ?.flagUrl ??
                                            AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  height: 35,
                                  // width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child:  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.0.w, horizontal: 15.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: oneVOneController
                                                  .quizModelSuccessScreen
                                                  .value
                                                  .participantB
                                                  ?.fullName ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        Container(
                                          height: 15.h,
                                          width: 2.w,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomText(
                                          text: oneVOneController
                                                  .quizModelSuccessScreen
                                                  .value
                                                  .participantB
                                                  ?.rank ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  //  Center(
                                  //   child: Padding(
                                  //     padding: EdgeInsets.all(5.0.w),
                                  //     child: CustomText(
                                  //       text: oneVOneController
                                  //               .quizModelSuccessScreen
                                  //               .value
                                  //               .participantB
                                  //               ?.fullName ??
                                  //           '',
                                  //       fontSize: 14,
                                  //       fontWeight: FontWeight.w600,
                                  //       color: AppColors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                ), 
                                  SizedBox( 
                                  width: 150.w,
                                   child: CustomText(
                                    top: 5.h,
                                    text: oneVOneController.quizModelSuccessScreen
                                            .value.participantB?.university ??
                                        '',
                                    fontSize: 12, 
                                    maxLines: 4,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                                                   ),
                                 ),

                                CustomText(
                                  top: 5.h,
                                  text:
                                      "${widget.finalResultModel.opponentScore ?? 0}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ],
                        ),
                  //=================================== End of Player Score Section ===============================
                  SizedBox(
                    height: 10.h,
                  ),

                  ///================== Name =================
                  oneVOneController
                              .quizModelSuccessScreen.value.participantB?.id ==
                          userId
                      ? CustomText(
                          top: 20.h,
                          text: oneVOneController.quizModelSuccessScreen.value
                                  .participantB?.fullName ??
                              '',
                          fontSize: 38,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        )
                      : CustomText(
                          top: 20.h,
                          text: oneVOneController.quizModelSuccessScreen.value
                                  .participantA?.fullName ??
                              '',
                          fontSize: 38,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),

                  ///================== Congratulation =================
                  CustomText(
                    text: widget.finalResultModel.result == AppStrings.win
                        ? AppStrings.congratulation
                        : AppStrings.loseGame,
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: widget.finalResultModel.result == AppStrings.win
                        ? AppColors.green
                        : AppColors.red,
                    bottom: 20.h,
                  ),
                  CustomImage(imageSrc: AppIcons.congratulationicon),

                  ///================== Xp =================
                  CustomText(
                    top: 10.h,
                    text: widget.finalResultModel.result == AppStrings.win
                        ? "+${widget.finalResultModel.xp ?? 0} XP"
                        : "${widget.finalResultModel.xp ?? 0} XP",
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: widget.finalResultModel.result == AppStrings.win
                        ? AppColors.green
                        : AppColors.red,
                    bottom: 20.h,
                  ), 
                  //Spacer(), 
                  // SizedBox(
                  //   height: 170.h,),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                    ),
                    child: Column(
                      children: [
                        oneVOneController.reMatchRequest.isNotEmpty
                            ? CustomText(
                                text: oneVOneController.reMatchRequest.value,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              )
                            : SizedBox(),
                        SizedBox(
                          height: 10.h,
                        ),

                        SizedBox(
                          height: 10.h,
                        ),
                        //============================= Rematch Button ===========================
                        CustomButton(
                          height: 45.h,
                          onTap: () async {
                            final userId = await SharePrefsHelper.getString(
                                AppConstants.userId);

                            if (userId ==
                                oneVOneController.quizModelSuccessScreen.value
                                    .participantA?.id) {
                              Get.to(
                                () => WaitForOpponentScreen(
                                  myFlagUrl: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantA
                                          ?.country
                                          ?.flagUrl ??
                                      "",
                                  myImageUrl: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantA
                                          ?.image ??
                                      "",
                                  myName: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantA
                                          ?.fullName ??
                                      "",
                                  isRematch: true,
                                  opponetId: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantB
                                          ?.id ??
                                      "",
                                  varsityName: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantA
                                          ?.university ??
                                      "",
                                  rank: oneVOneController.quizModelSuccessScreen
                                          .value.participantA?.rank ??
                                      "",
                                ),
                              );
                            } else {
                              Get.to(
                                () => WaitForOpponentScreen(
                                  myFlagUrl: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantB
                                          ?.country
                                          ?.flagUrl ??
                                      "",
                                  myImageUrl: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantB
                                          ?.image ??
                                      "",
                                  myName: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantB
                                          ?.fullName ??
                                      "",
                                  isRematch: true,
                                  opponetId: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantA
                                          ?.id ??
                                      "",
                                  varsityName: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantB
                                          ?.university ??
                                      "",
                                  rank: oneVOneController.quizModelSuccessScreen
                                          .value.participantB?.rank ??
                                      "",
                                ),
                              );
                            }
                            //  oneVOneController.playFriend(
                            //     isRematch: true,
                            //     opponentId: oneVOneController.quizModelSuccessScreen.value.participantA?.id ?? "");
                          },
                          title: AppStrings.rematch,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),

                        CustomButton(
                          height: 45.h,
                          fillColor: Colors.transparent,
                          isBorder: true,
                          borderWidth: 1,
                          textColor: AppColors.primary,
                          onTap: () async {
                            final userId = await SharePrefsHelper.getString(
                                AppConstants.userId);

                            if (userId ==
                                oneVOneController.quizModelSuccessScreen.value
                                    .participantA?.id) {
                              oneVOneController.backToHomeAction(
                                  opponentId: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantB
                                          ?.id ??
                                      "");
                            } else {
                              oneVOneController.backToHomeAction(
                                  opponentId: oneVOneController
                                          .quizModelSuccessScreen
                                          .value
                                          .participantA
                                          ?.id ??
                                      "");
                            }

                            // Get.offAllNamed(AppRoutes.homeScreen);
                          },
                          title: AppStrings.backToHome,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //======================== Retrun Participent B =================
  Widget buldParticipantB(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: SvgPicture.asset(
              AppImages.quizImage,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                top: 80.h,
                left: 0,
                right: 0,
              ),
              child: Column(
                children: [
                  //=========================== Start =========================================

                  oneVOneController.invitationModelSucessScreen.value.quiz
                              ?.participantA?.id ==
                          userId
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ///================== 1st Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: oneVOneController
                                              .invitationModelSucessScreen
                                              .value
                                              .quiz
                                              ?.participantA
                                              ?.image ??
                                          AppConstants.unkown,
                                      height: imageSize.h,
                                      width: imageSize.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantA
                                                ?.country
                                                ?.flagUrl ??
                                            AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  height: 35,
                                  //  width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child:  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.0.w, horizontal: 15.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantA
                                                ?.fullName ??
                                            "",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        Container(
                                          height: 15.h,
                                          width: 2.w,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomText(
                                          text: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantA
                                                ?.rank ??
                                            "",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  
                                  // Center(
                                  //   child: Padding(
                                  //     padding: EdgeInsets.all(5.0.w),
                                  //     child: CustomText(
                                  //       text: oneVOneController
                                  //               .invitationModelSucessScreen
                                  //               .value
                                  //               .quiz
                                  //               ?.participantA
                                  //               ?.fullName ??
                                  //           "",
                                  //       fontSize: 14,
                                  //       fontWeight: FontWeight.w600,
                                  //       color: AppColors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                ), 
                                 SizedBox( 
                                  width: 130.w,
                                   child: CustomText(
                                    top: 5.h,
                                    text: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantA
                                                ?.university ??
                                            "",
                                    fontSize: 12, 
                                    maxLines: 4,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                                                   ),
                                 ),
                                CustomText(
                                  top: 10.h,
                                  text:
                                      "${widget.finalResultModel.playerScore ?? 0}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),

                            ///================== VS Icon ====================
                            Column(
                              children: [ 
                                SizedBox(height: 60.h),
                                Center(child: CustomImage(imageSrc: AppIcons.vsIcon)),
                              ],
                            ),

                            ///================== 2nd Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: oneVOneController
                                              .invitationModelSucessScreen
                                              .value
                                              .quiz
                                              ?.participantB
                                              ?.image ??
                                          AppConstants.unkown,
                                      height: imageSize.h,
                                      width: imageSize.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantB
                                                ?.country
                                                ?.flagUrl ??
                                            AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  height: 35,
                                  // width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.0.w, horizontal: 15.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantB
                                                ?.fullName ??
                                            "",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        Container(
                                          height: 15.h,
                                          width: 2.w,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomText(
                                          text: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantB
                                                ?.rank ??
                                            "",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  //  Center(
                                  //   child: Padding(
                                  //     padding: EdgeInsets.all(5.0.w),
                                  //     child: CustomText(
                                  //       text: oneVOneController
                                  //               .invitationModelSucessScreen
                                  //               .value
                                  //               .quiz
                                  //               ?.participantB
                                  //               ?.fullName ??
                                  //           "",
                                  //       fontSize: 14,
                                  //       fontWeight: FontWeight.w600,
                                  //       color: AppColors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                ), 
                                 SizedBox( 
                                  width: 130.w,
                                   child: CustomText(
                                    top: 5.h,
                                    text: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantB
                                                ?.university ??
                                            "",
                                    fontSize: 12, 
                                    maxLines: 4,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                                                   ),
                                 ),
                                CustomText(
                                  top: 10.h,
                                  text:
                                      "${widget.finalResultModel.opponentScore ?? 0}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ///================== 1st Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: oneVOneController
                                              .invitationModelSucessScreen
                                              .value
                                              .quiz
                                              ?.participantB
                                              ?.image ??
                                          AppConstants.unkown,
                                      height: imageSize.h,
                                      width: imageSize.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantB
                                                ?.country
                                                ?.flagUrl ??
                                            AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  height: 35,
                                  //  width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child:   Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.0.w, horizontal: 15.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: oneVOneController
                                                  .invitationModelSucessScreen
                                                  .value.quiz
                                                  ?.participantB
                                                  ?.fullName ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        Container(
                                          height: 15.h,
                                          width: 2.w,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomText(
                                          text: oneVOneController
                                                  .invitationModelSucessScreen
                                                  .value.quiz
                                                  ?.participantB
                                                  ?.rank ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  // Center(
                                  //   child: Padding(
                                  //     padding: EdgeInsets.all(5.0.w),
                                  //     child: CustomText(
                                  //       text: oneVOneController
                                  //               .invitationModelSucessScreen
                                  //               .value
                                  //               .quiz
                                  //               ?.participantB
                                  //               ?.fullName ??
                                  //           "",
                                  //       fontSize: 14,
                                  //       fontWeight: FontWeight.w600,
                                  //       color: AppColors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                ), 
                                 SizedBox( 
                                  width: 130.w,
                                   child: CustomText(
                                    top: 5.h,
                                    text: oneVOneController
                                                  .invitationModelSucessScreen
                                                  .value.quiz
                                                  ?.participantB
                                                  ?.university ??
                                              '',
                                    fontSize: 12, 
                                    maxLines: 4,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                                                   ),
                                 ),
                                CustomText(
                                  top: 10.h,
                                  text:
                                      "${widget.finalResultModel.playerScore ?? 0}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),

                            ///================== VS Icon ====================
                            Column(
                              children: [ 
                                SizedBox(height: 60.h),
                                Center(child: CustomImage(imageSrc: AppIcons.vsIcon)),
                              ],
                            ),

                            ///================== 2nd Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl: oneVOneController
                                              .invitationModelSucessScreen
                                              .value
                                              .quiz
                                              ?.participantA
                                              ?.image ??
                                          AppConstants.unkown,
                                      height: imageSize.h,
                                      width: imageSize.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: oneVOneController
                                                .invitationModelSucessScreen
                                                .value
                                                .quiz
                                                ?.participantA
                                                ?.country
                                                ?.flagUrl ??
                                            AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  height: 35,
                                  // width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.0.w, horizontal: 15.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: oneVOneController
                                                  .invitationModelSucessScreen
                                                  .value.quiz
                                                  ?.participantA
                                                  ?.fullName ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        Container(
                                          height: 15.h,
                                          width: 2.w,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomText(
                                          text: oneVOneController
                                                  .invitationModelSucessScreen
                                                  .value.quiz
                                                  ?.participantA
                                                  ?.rank ??
                                              '',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  
                                  //  Center(
                                  //   child: Padding(
                                  //     padding: EdgeInsets.all(5.0.w),
                                  //     child: CustomText(
                                  //       text: oneVOneController
                                  //               .invitationModelSucessScreen
                                  //               .value
                                  //               .quiz
                                  //               ?.participantA
                                  //               ?.fullName ??
                                  //           "",
                                  //       fontSize: 14,
                                  //       fontWeight: FontWeight.w600,
                                  //       color: AppColors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                ), 
                                 SizedBox( 
                                  width: 130.w,
                                   child: CustomText(
                                    top: 5.h,
                                    text: oneVOneController
                                                  .invitationModelSucessScreen
                                                  .value.quiz
                                                  ?.participantA
                                                  ?.university ??
                                              '',
                                    fontSize: 12, 
                                    maxLines: 4,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                                                   ),
                                 ),
                                CustomText(
                                  top: 10.h,
                                  text:
                                      "${widget.finalResultModel.opponentScore ?? 0}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ],
                        ),
                  //================================ End  ================================
                  SizedBox(
                    height: 10.h,
                  ),
                  

                  ///================== Name =================
                  oneVOneController.invitationModelSucessScreen.value.quiz
                              ?.participantA?.id ==
                          userId
                      ? CustomText(
                          top: 20.h,
                          text: oneVOneController.invitationModelSucessScreen
                                  .value.quiz?.participantA?.fullName ??
                              "",
                          fontSize: 38,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        )
                      : CustomText(
                          top: 20.h,
                          text: oneVOneController.invitationModelSucessScreen
                                  .value.quiz?.participantB?.fullName ??
                              "",
                          fontSize: 38,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),

                  ///================== Congratulation =================
                  CustomText(
                    text: widget.finalResultModel.result == AppStrings.win
                        ? AppStrings.congratulation
                        : AppStrings.loseGame,
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: widget.finalResultModel.result == AppStrings.win
                        ? AppColors.green
                        : AppColors.red,
                    bottom: 20.h,
                  ),
                  CustomImage(imageSrc: AppIcons.congratulationicon),

                  ///================== Xp =================
                  CustomText(
                    top: 10.h,
                    text: widget.finalResultModel.result == AppStrings.win
                        ? "+${widget.finalResultModel.xp ?? 0} XP"
                        : "${widget.finalResultModel.xp ?? 0} XP",
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: widget.finalResultModel.result == AppStrings.win
                        ? AppColors.green
                        : AppColors.red,
                    bottom: 20.h,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                    ),
                    child: Column(
                      children: [
                        oneVOneController.reMatchRequest.isNotEmpty
                            ? CustomText(
                                text: oneVOneController.reMatchRequest.value,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              )
                            : SizedBox(),
                        SizedBox(
                          height: 10.h,
                        ),

                        SizedBox(
                          height: 10.h,
                        ),
                        //============================= Rematch Button ===========================
                        CustomButton(
                          height: 45.h,
                          onTap: () async {
                            final userId = await SharePrefsHelper.getString(
                                AppConstants.userId);

                            if (userId ==
                                oneVOneController.invitationModelSucessScreen
                                    .value.quiz?.participantA?.id) {
                              Get.to(
                                () => WaitForOpponentScreen(
                                  myFlagUrl: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantA
                                          ?.country
                                          ?.flagUrl ??
                                      "",
                                  myImageUrl: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantA
                                          ?.image ??
                                      "",
                                  myName: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantA
                                          ?.fullName ??
                                      "",
                                  isRematch: true,
                                  opponetId: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantB
                                          ?.id ??
                                      "",
                                  varsityName: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantA
                                          ?.university ??
                                      "",
                                  rank: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantA
                                          ?.rank ??
                                      "",
                                ),
                              );
                            } else {
                              Get.to(
                                () => WaitForOpponentScreen(
                                  myFlagUrl: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantB
                                          ?.country
                                          ?.flagUrl ??
                                      "",
                                  myImageUrl: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantB
                                          ?.image ??
                                      "",
                                  myName: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantB
                                          ?.fullName ??
                                      "",
                                  isRematch: true,
                                  opponetId: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantA
                                          ?.id ??
                                      "",
                                  varsityName: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantB
                                          ?.university ??
                                      "",
                                  rank: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantB
                                          ?.rank ??
                                      "",
                                ),
                              );
                            }

                            // oneVOneController.playFriend(
                            //     isRematch: true,
                            //     opponentId: oneVOneController
                            //             .invitationModelSucessScreen
                            //             .value
                            //             .quiz
                            //             ?.participantB
                            //             ?.id ??
                            //         "");
                          },
                          title: AppStrings.rematch,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        // CustomButton(
                        //   height: 45.h,
                        //   fillColor: Colors.transparent,
                        //   isBorder: true,
                        //   borderWidth: 1,
                        //   textColor: AppColors.primary,
                        //   onTap: () {},
                        //   title: AppStrings.findOpponent,
                        // ),
                        // SizedBox(
                        //   height: 10.h,
                        // ),
                        CustomButton(
                          height: 45.h,
                          fillColor: Colors.transparent,
                          isBorder: true,
                          borderWidth: 1,
                          textColor: AppColors.primary,
                          onTap: () async {
                            final userId = await SharePrefsHelper.getString(
                                AppConstants.userId);

                            if (userId ==
                                oneVOneController.invitationModelSucessScreen
                                    .value.quiz?.participantA?.id) {
                              oneVOneController.backToHomeAction(
                                  opponentId: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantB
                                          ?.id ??
                                      "");
                            } else {
                              oneVOneController.backToHomeAction(
                                  opponentId: oneVOneController
                                          .invitationModelSucessScreen
                                          .value
                                          .quiz
                                          ?.participantA
                                          ?.id ??
                                      "");
                            }
                            // Get.offAllNamed(AppRoutes.homeScreen);
                          },
                          title: AppStrings.backToHome,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
