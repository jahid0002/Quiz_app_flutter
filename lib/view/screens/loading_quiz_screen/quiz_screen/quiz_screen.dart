// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/helper/time_converter/time_converter.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_slider/custom_slider.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_controller/friend_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_controller/invitation_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/inner_widget/custom_quiz_row.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_model/quiz_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final double optionSize = 14.w;
  @override
  void initState() {
    super.initState();

    listenEvent();
    selected();
  }

  final InvitationController invitationController =
      Get.find<InvitationController>();

  final FriendController friendController = Get.find<FriendController>();
  final QuizController quizController = Get.find<QuizController>();

//============================== Right Function =======================
  selected() {
    if (friendController.quizModel.value.participantA?.fullName != null) {
      quizController.quizModel.value = friendController.quizModel.value;
      timeScoreA();
    } else {
      quizController.invitationModel.value =
          invitationController.invitationModel.value;
      timeScoreB();
    }
  }

  //=================== Opponent Score =======================
  var oponentScrore = 0;
  int index = 0;
  Color a = AppColors.primary;
  Color b = AppColors.primary;
  Color c = AppColors.primary;
  Color d = AppColors.primary;
  Color e = AppColors.primary;
  bool isSubmit = false;

//============================== Time and Score =======================
  String status = AppStrings.playing;
  double totalScore = 0;

  double readTime = 5;
  double answerTime = 10;

  double score = 0;

  bool isReadTime = true;
  bool firstTime = true;
  //============================= Time and Score =======================
  void timeScoreA() {
    //bool firstTime = true;

    if (firstTime) {
      firstTime = false;
      readTime = DateConverter.parseTime(
          friendController.quizModel.value.questions![index].readTime!);
      answerTime = DateConverter.parseTime(
          friendController.quizModel.value.questions![index].answerTime!);
     if(mounted){
       setState(() {});
     }
    }

    if (isReadTime) {
      Future.delayed(Duration(seconds: 1), () {
        if (readTime == 0) {
          isReadTime = false;
        }
        readTime -= 1;
     if(mounted){
       setState(() {});
     }
        timeScoreA();
      });
    } else {
      Future.delayed(Duration(seconds: 1), () {
      if(mounted){
          setState(() {
          if (answerTime == 0) {
            if (index <
                friendController.quizModel.value.questions!.length - 1) {
              index += 1;
              isSubmit = false;
              isReadTime = true;
              readTime = DateConverter.parseTime(
                  friendController.quizModel.value.questions![index].readTime!);
              answerTime = DateConverter.parseTime(friendController
                  .quizModel.value.questions![index].answerTime!);
            } else {
              //  Get.toNamed(AppRoutes.quizSuccess);
              sendEvent(
                  quizId: friendController.quizModel.value.quizId ?? "",
                  participantId:
                      friendController.quizModel.value.participantA?.id ?? "",
                  score: totalScore,
                  index: index,
                  questionLength:
                      friendController.quizModel.value.questions?.length ?? 0);
              return;
            }
          }
          answerTime -= 1;
          timeScoreA();
        });
      }
      });
    }
  }

  //======================= Participant A =======================

  void submitProcessPartA(
      {required String result,
      required String option,
      required String answer}) {
    if (!isSubmit) {
      isSubmit = true;
    if(mounted){
       setState(() {});
     }
      debugPrint("========================>> $result");

      if (result == answer) {
        // ====================== Total Score ======================

        double time = DateConverter.parseTime(
            friendController.quizModel.value.questions![index].answerTime!);

        double onTime = time - answerTime;
        double score = 20 - onTime;

        totalScore += score;

        if (option == "a") {
          a = AppColors.green;
        } else if (option == "b") {
          b = AppColors.green;
        } else if (option == "c") {
          c = AppColors.green;
        } else if (option == "d") {
          d = AppColors.green;
        } else if (option == "e") {
          e = AppColors.green;
        }
      } else {
        if (option == "a") {
          a = AppColors.red;
        } else if (option == "b") {
          b = AppColors.red;
        } else if (option == "c") {
          c = AppColors.red;
        } else if (option == "d") {
          d = AppColors.red;
        } else if (option == "e") {
          e = AppColors.red;
        }
      }

      //===========================  Show Right Answer   =======================
      if (friendController.quizModel.value.questions != null) {
        String? dataA =
            friendController.quizModel.value.questions![index].options?.optionA;
        String? dataB =
            friendController.quizModel.value.questions![index].options?.optionB;
        String? dataC =
            friendController.quizModel.value.questions![index].options?.optionC;
        String? dataD =
            friendController.quizModel.value.questions![index].options?.optionD;
        String? dataE =
            friendController.quizModel.value.questions![index].options?.optionE;

        if (answer == dataA) {
          a = AppColors.green;
        } else if (answer == dataB) {
          b = AppColors.green;
        } else if (answer == dataC) {
          c = AppColors.green;
        } else if (answer == dataD) {
          d = AppColors.green;
        } else if (answer == dataE) {
          e = AppColors.green;
        }
      }

   if(mounted){
       setState(() {});
     }

      sendEvent(
          quizId: friendController.quizModel.value.quizId ?? "",
          participantId:
              friendController.quizModel.value.participantA?.id ?? "",
          score: totalScore,
          index: index,
          questionLength:
              friendController.quizModel.value.questions?.length ?? 0);

      if (index < friendController.quizModel.value.questions!.length - 1) {
        Future.delayed(Duration(seconds: 1), () {
          index++;

          a = AppColors.primary;
          b = AppColors.primary;
          c = AppColors.primary;
          d = AppColors.primary;
          e = AppColors.primary;
          isSubmit = false;
          isReadTime = true;
          readTime = DateConverter.parseTime(
              friendController.quizModel.value.questions![index].readTime!);
          answerTime = DateConverter.parseTime(
              friendController.quizModel.value.questions![index].answerTime!);
          // timeScore();

           if(mounted){
       setState(() {});
     }
        });
      } else {
        // Get.toNamed(AppRoutes.resultScreen);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    //  debugPrint("whoAreYou: ${widget.whoAreYou}");
    return Obx(() {
      if (friendController.quizModel.value.participantA?.fullName != null) {
        return buldParticipantA(context);
      } else {
        return buldParticipantB(context);
      }
    });
  }

  buldParticipantA(context) {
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
              padding: const EdgeInsets.only(
                top: 80,
                left: 20,
                right: 20,
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    width: MediaQuery.sizeOf(context).width,
                    decoration: BoxDecoration(
                        color: AppColors.purple.withOpacity(0.5),
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ///================== 1st Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl:
                                          // friendController.quizModel.value
                                          //         .participantA?.image ??
                                          AppConstants.bdFlag,
                                      height: 50.h,
                                      width: 50.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 15.h,
                                ),
                                Container(
                                  // height: 35,
                                  // width: 150.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(5.0.w),
                                      child: CustomText(
                                        text: friendController.quizModel.value
                                                .participantA?.fullName ??
                                            "",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                //=================== Participant A Score ===================
                                CustomText(
                                  top: 10.h,
                                  text: "${totalScore.toInt()}",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),

                            ///================== VS Icon ====================
                            CustomImage(imageSrc: AppIcons.vsIcon),

                            ///================== 2nd Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl:
                                          // friendController.quizModel.value.participantB?.image??
                                          AppConstants.userNtr,
                                      height: 50.h,
                                      width: 50.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: AppConstants.pkFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 15.h,
                                ),
                                Container(
                                  // height: 35,
                                  //  width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(5.0.w),
                                      child: CustomText(
                                        text: friendController.quizModel.value
                                                .participantB?.fullName ??
                                            "",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                //===================== Participant B Score ================
                                CustomText(
                                  top: 10.h,
                                  text: oponentScrore.toString(),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(
                              text:
                                  "${isReadTime ? readTime.toInt() : answerTime.toInt()} s",
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.red,
                              right: 20,
                            ),

////////////////////// ================== SLIDER ====================

                            Flexible(
                              child: CustomSlider(
                                height: 12.h,
                                currentWidth: 150.w,
                                currentValue:
                                    isReadTime ? readTime : answerTime,
                                min: 0,
                                max: isReadTime
                                    ? DateConverter.parseTime(friendController
                                        .quizModel
                                        .value
                                        .questions![index]
                                        .readTime!)
                                    : DateConverter.parseTime(friendController
                                        .quizModel
                                        .value
                                        .questions![index]
                                        .answerTime!),
                                color: isReadTime
                                    ? AppColors.red
                                    : AppColors.green,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ///================== 1 =================
                      CustomText(
                        text: "${index + 1}",
                        fontSize: 60.w,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),

                      ///================== / =================
                      CustomText(
                        text: "/",
                        fontSize: 60.w,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),

                      ///================== 8 =================
                      Column(
                        children: [
                          SizedBox(
                            height: 40.h,
                          ),
                          CustomText(
                            text: friendController
                                    .quizModel.value.questions?.length
                                    .toString() ??
                                "",
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                  //=========================== Question =========================
                  SizedBox(
                    // height: 200.h,
                    child: CustomText(
                      text: friendController
                              .quizModel.value.questions?[index].question ??
                          "",
                      fontSize: 16.w,
                      fontWeight: FontWeight.w600,
                      maxLines: 4,
                      textAlign: TextAlign.justify,
                      color: AppColors.neutral,
                      bottom: 30.h,
                    ),
                  ),
                  Column(
                    children: [
                      ///================== A =================
                      CustomQuizRow(
                        color: a,
                        optionName: "A",
                        option: friendController.quizModel.value
                                .questions?[index].options?.optionA ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: friendController.quizModel.value
                                      .questions?[index].options?.optionA ??
                                  "",
                              option: "a",
                              answer: friendController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //================== B =================

                      CustomQuizRow(
                        color: b,
                        optionName: "B",
                        option: friendController.quizModel.value
                                .questions?[index].options?.optionB ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: friendController.quizModel.value
                                      .questions?[index].options?.optionB ??
                                  "",
                              option: "b",
                              answer: friendController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //================== C =================
                      CustomQuizRow(
                        color: c,
                        optionName: "C",
                        option: friendController.quizModel.value
                                .questions?[index].options?.optionC ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: friendController.quizModel.value
                                      .questions?[index].options?.optionC ??
                                  "",
                              option: "c",
                              answer: friendController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //================== D =================
                      CustomQuizRow(
                        color: d,
                        optionName: "D",
                        option: friendController.quizModel.value
                                .questions?[index].options?.optionD ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: friendController.quizModel.value
                                      .questions?[index].options?.optionD ??
                                  "",
                              option: "d",
                              answer: friendController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //================== E =================
                      CustomQuizRow(
                        color: e,
                        optionName: "E",
                        option: friendController.quizModel.value
                                .questions?[index].options?.optionE ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: friendController.quizModel.value
                                      .questions?[index].options?.optionE ??
                                  "",
                              option: "e",
                              answer: friendController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //  Get.toNamed(AppRoutes.quizSuccess);
                      SizedBox(
                        height: 40.h,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
//================================== PARTICIPANT B Time ================================

  void timeScoreB() {
    //bool firstTime = true;

    if (firstTime) {
      firstTime = false;
      readTime = DateConverter.parseTime(invitationController
          .invitationModel.value.quiz!.questions![index].readTime!);
      answerTime = DateConverter.parseTime(invitationController
          .invitationModel.value.quiz!.questions![index].answerTime!);
     if(mounted){
       setState(() {});
     }
    }

    if (isReadTime) {
      Future.delayed(Duration(seconds: 1), () {
        if (readTime == 0) {
          isReadTime = false;
        }
        readTime -= 1;
     if(mounted){
       setState(() {});
     }
        timeScoreB();
      });
    } else {
      Future.delayed(Duration(seconds: 1), () {
       if(mounted){
         setState(() {
          if (answerTime == 0) {
            if (index <
                invitationController
                        .invitationModel.value.quiz!.questions!.length -
                    1) {
              index += 1;
              isSubmit = false;
              isReadTime = true;
              readTime = DateConverter.parseTime(invitationController
                  .invitationModel.value.quiz!.questions![index].readTime!);
              answerTime = DateConverter.parseTime(invitationController
                  .invitationModel.value.quiz!.questions![index].answerTime!);
            } else {
              // Get.toNamed(AppRoutes.quizSuccess);
              sendEvent(
                  quizId:
                      invitationController.invitationModel.value.quizId ?? "",
                  participantId: invitationController
                          .invitationModel.value.quiz?.participantB?.id ??
                      "",
                  score: totalScore,
                  index: index,
                  questionLength: invitationController
                          .invitationModel.value.quiz?.questions?.length ??
                      0);

              return;
            }
          }
          answerTime -= 1;
          timeScoreB();
        });
       }
      });
    }
  }

//================================== PARTICIPANT B Point & Option ================================
  void submitProcessPartB(
      {required String result,
      required String option,
      required String answer}) {
    if (!isSubmit) {
      isSubmit = true;
 if(mounted){
       setState(() {});
     }
      debugPrint("========================>> $result");

      if (result == answer) {
        // ====================== Total Score ======================

        double time = DateConverter.parseTime(invitationController
            .invitationModel.value.quiz!.questions![index].answerTime!);

        double onTime = time - answerTime;
        double score = 20 - onTime;

        totalScore += score;

        if (option == "a") {
          a = AppColors.green;
        } else if (option == "b") {
          b = AppColors.green;
        } else if (option == "c") {
          c = AppColors.green;
        } else if (option == "d") {
          d = AppColors.green;
        } else if (option == "e") {
          e = AppColors.green;
        }
      } else {
        if (option == "a") {
          a = AppColors.red;
        } else if (option == "b") {
          b = AppColors.red;
        } else if (option == "c") {
          c = AppColors.red;
        } else if (option == "d") {
          d = AppColors.red;
        } else if (option == "e") {
          e = AppColors.red;
        }
      }

      //===========================  Show Right Answer   =======================
      if (invitationController.invitationModel.value.quiz!.questions != null) {
        String? dataA = invitationController
            .invitationModel.value.quiz!.questions![index].options?.optionA;
        String? dataB = invitationController
            .invitationModel.value.quiz!.questions![index].options?.optionB;
        String? dataC = invitationController
            .invitationModel.value.quiz!.questions![index].options?.optionC;
        String? dataD = invitationController
            .invitationModel.value.quiz!.questions![index].options?.optionD;
        String? dataE = invitationController
            .invitationModel.value.quiz!.questions![index].options?.optionE;

        if (answer == dataA) {
          a = AppColors.green;
        } else if (answer == dataB) {
          b = AppColors.green;
        } else if (answer == dataC) {
          c = AppColors.green;
        } else if (answer == dataD) {
          d = AppColors.green;
        } else if (answer == dataE) {
          e = AppColors.green;
        }
      }

     if(mounted){
       setState(() {});
     }
      sendEvent(
          quizId: invitationController.invitationModel.value.quizId ?? "",
          participantId: invitationController
                  .invitationModel.value.quiz?.participantB?.id ??
              "",
          score: totalScore,
          index: index,
          questionLength: invitationController
                  .invitationModel.value.quiz?.questions?.length ??
              0);

      if (index <
          invitationController.invitationModel.value.quiz!.questions!.length -
              1) {
        Future.delayed(Duration(seconds: 1), () {
          index++;

          a = AppColors.primary;
          b = AppColors.primary;
          c = AppColors.primary;
          d = AppColors.primary;
          e = AppColors.primary;
          isSubmit = false;
          isReadTime = true;
          readTime = DateConverter.parseTime(invitationController
              .invitationModel.value.quiz!.questions![index].readTime!);
          answerTime = DateConverter.parseTime(invitationController
              .invitationModel.value.quiz!.questions![index].answerTime!);
          // timeScore();

   if(mounted){
       setState(() {});
     }
        });
      } else {
        // Get.toNamed(AppRoutes.resultScreen);
      }
    }
  }

  buldParticipantB(context) {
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
              padding: const EdgeInsets.only(
                top: 80,
                left: 20,
                right: 20,
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    width: MediaQuery.sizeOf(context).width,
                    decoration: BoxDecoration(
                        color: AppColors.purple.withOpacity(0.5),
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ///================== 1st Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl:
                                          //  invitationController.invitationModel.value.quiz?.participantB?.image??
                                          AppConstants.userNtr,
                                      height: 50.h,
                                      width: 50.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: AppConstants.pkFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 15.h,
                                ),
                                Container(
                                  height: 35,
                                  // width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0.w),
                                      child: CustomText(
                                        text: invitationController
                                                .invitationModel
                                                .value
                                                .quiz
                                                ?.participantB
                                                ?.fullName ??
                                            "",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                CustomText(
                                  top: 10.h,
                                  text: totalScore.toInt().toString(),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),

                            ///================== VS Icon ====================
                            CustomImage(imageSrc: AppIcons.vsIcon),

                            ///================== 2nd Person =================
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ///================== Profile Image ====================
                                    CustomNetworkImage(
                                      imageUrl:

                                          //  invitationController
                                          //         .invitationModel
                                          //         .value
                                          //         .quiz
                                          //         ?.participantA
                                          //         ?.image ??
                                          AppConstants.bdFlag,
                                      height: 50.h,
                                      width: 50.w,
                                      boxShape: BoxShape.circle,
                                    ),

                                    ///================== Flag Image ====================
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CustomNetworkImage(
                                        imageUrl: AppConstants.bdFlag,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 15.h,
                                ),
                                Container(
                                  height: 35,
                                  // width: 100.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(5.0.w),
                                      child: CustomText(
                                        text: invitationController
                                                .invitationModel
                                                .value
                                                .quiz
                                                ?.participantA
                                                ?.fullName ??
                                            "",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                //=================== Score ===================
                                CustomText(
                                  top: 10.h,
                                  text: "$oponentScrore",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(
                              text:
                                  "${isReadTime ? readTime.toInt() : answerTime.toInt()} s",
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.red,
                              right: 20,
                            ),
                            //================== Slider ====================
                            Flexible(
                              child: CustomSlider(
                                height: 12.h,
                                currentWidth: 150.w,
                                currentValue:
                                    isReadTime ? readTime : answerTime,
                                min: 0,
                                max: isReadTime
                                    ? DateConverter.parseTime(
                                        invitationController
                                            .invitationModel
                                            .value
                                            .quiz!
                                            .questions![index]
                                            .readTime!)
                                    : DateConverter.parseTime(
                                        invitationController
                                            .invitationModel
                                            .value
                                            .quiz!
                                            .questions![index]
                                            .answerTime!),
                                color: isReadTime
                                    ? AppColors.red
                                    : AppColors.green,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ///================== 1 =================
                      CustomText(
                        text: "${index + 1}",
                        fontSize: 60.w,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),

                      ///================== / =================
                      CustomText(
                        text: "/",
                        fontSize: 60.w,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),

                      ///================== 8 =================
                      Column(
                        children: [
                          SizedBox(
                            height: 40.h,
                          ),
                          CustomText(
                            text: invitationController.invitationModel.value
                                    .quiz?.questions?.length
                                    .toString() ??
                                "",
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    child: CustomText(
                      text: invitationController.invitationModel.value.quiz
                              ?.questions?[index].question ??
                          "",
                      fontSize: 16.w,
                      fontWeight: FontWeight.w600,
                      maxLines: 4,
                      textAlign: TextAlign.justify,
                      color: AppColors.neutral,
                      bottom: 30.h,
                    ),
                  ),
                  Column(
                    children: [
                      ///================== A =================
                      CustomQuizRow(
                        color: a,
                        optionName: "A",
                        option: invitationController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionA ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.optionA ??
                                "",
                            option: "a",
                            answer: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      //================== B =================
                      CustomQuizRow(
                        color: b,
                        optionName: "B",
                        option: invitationController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionB ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.optionB ??
                                "",
                            option: "b",
                            answer: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      //================== C =================
                      CustomQuizRow(
                        color: c,
                        optionName: "C",
                        option: invitationController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionC ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.optionC ??
                                "",
                            option: "c",
                            answer: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      //================== D =================
                      CustomQuizRow(
                        color: d,
                        optionName: "D",
                        option: invitationController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionD ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.optionD ??
                                "",
                            option: "d",
                            answer: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      //================== E =================
                      CustomQuizRow(
                        color: e,
                        optionName: "E",
                        option: invitationController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionE ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.optionE ??
                                "",
                            option: "e",
                            answer: invitationController.invitationModel.value
                                    .quiz?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      SizedBox(
                        height: 40.h,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

//===================================>> SEND EVENT <<==================================   
bool isFinish = false;
  sendEvent(
      {required String quizId,
      required String participantId,
      required double score,
      required int index,
      required int questionLength}) {
    String state =
        index + 1 == questionLength ? AppStrings.finish : AppStrings.playing;

    debugPrint(
        "=======================>> Send Event $quizId $participantId $score $state");

    var event = {
      "quizId": quizId,
      "participantId": participantId,
      "score": score.toInt(),
      "state": state
    };

    SocketApi.sendEvent("update-score", event);

    if(!isFinish){ 
     
      if (friendController.quizModel.value.participantA != null) {
      if (
       // status == AppStrings.finish &&
          index + 1 == friendController.quizModel.value.questions!.length) {
        debugPrint(
            "=======================>> Participant A Finish with Send Response");
        sendResult(
          quizId: friendController.quizModel.value.quizId ?? '',
          participantId:
              friendController.quizModel.value.participantA?.id ?? '',
        ); 
         isFinish = true;  
      if(mounted){
        setState(() {
          
        });
      }
      }
    } else {
      if (
        //status == AppStrings.finish &&
          index + 1 ==
              invitationController
                  .invitationModel.value.quiz!.questions!.length) {
        debugPrint(
            "=======================>> Participant B Finish with Send Response");
        sendResult(
          quizId: invitationController.invitationModel.value.quiz?.quizId ?? "",
          participantId: invitationController
                  .invitationModel.value.quiz?.participantB?.id ??
              "",
        ); 
         isFinish = true;  
      if(mounted){
        setState(() {
          
        });
      }
      } 
    }
    }else{
      debugPrint("==============================>> All Ready Finish");
    }

    debugPrint("==============================>> Send Event $event");
  }

  //===================================>> LISTEN EVENT <<==================================
  listenEvent() {
    debugPrint(
        "=======================>> Get Online Score Socket On ================..");

    SocketApi.socket.on("score-update", (dynamic data) {
      debugPrint("=======================>> Received Online Score $data");

      Map<String, dynamic> dataMap = data;

      oponentScrore = dataMap["score"];
      status = dataMap["state"];
      if (mounted) {
        setState(() {});
      }

      // if (friendController.quizModel.value.participantA != null) {
      //   if (dataMap["state"] == AppStrings.finish &&
      //       index + 1 == friendController.quizModel.value.questions!.length) {
      //     debugPrint(
      //         "=======================>> Participant A Finish with Received Response");
      //     sendResult(
      //       quizId: friendController.quizModel.value.quizId ?? '',
      //       participantId:
      //           friendController.quizModel.value.participantA?.id ?? '',
      //     );
      //   }
      // } else {
      //   if (dataMap["state"] == AppStrings.finish &&
      //       index + 1 ==
      //           invitationController
      //               .invitationModel.value.quiz!.questions!.length) {
      //     debugPrint(
      //         "=======================>> Participant B Finish with Received Response");

      //     sendResult(
      //       quizId:
      //           invitationController.invitationModel.value.quiz?.quizId ?? "",
      //       participantId: invitationController
      //               .invitationModel.value.quiz?.participantB?.id ??
      //           "",
      //     );
      //   }
      // }

      debugPrint("=======================>> Parse Data $dataMap");
    });
  }

  sendResult({required String quizId, required String participantId}) async {
    var body = {
      "_quizId": quizId,
      "participantId": participantId,
      "score": totalScore.toInt(),
      "failedQuestions": [
        {
          "_mainId": "673082bcd306cac25ffdb35e",
          "questionId": "5680",
          "performAnswer": "Feni"
        },
        {
          "_mainId": "673089b1a6c0c80bf68f8c61",
          "questionId": "4047",
          "performAnswer": "1952"
        }
      ]
    };

    var response =
        await ApiClient.postData(ApiUrl.submitQuiz, jsonEncode(body));

    if (response.statusCode == 200) {
      if (response.body["status"] == "success") {
        quizController.finalResultModel.value =
            FinalResultModel.fromJson(response.body["data"]);
        quizController.finalResultModel.refresh();
        debugPrint("Final Result ${quizController.finalResultModel.value}");

        Get.offAllNamed(AppRoutes.quizSuccess);
      } else {
        quizController.finishQuiz();
      }
    }
  }
}
