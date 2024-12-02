// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/helper/time_converter/time_converter.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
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
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/inner_widget/custom_quiz_row.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_model/quiz_model.dart';
import 'package:flutter_project_quiz_app/view/screens/loading_quiz_screen/quiz_screen/quiz_model/worng_answer_model.dart';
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

    // Ensure controllers are ready before accessing their data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      quizController.onReady();

      quizController.dataDecode();
      isFinish = false;
      listenEvent();
      finishQuiz();
      selected(); // Defer calling `selected()` until after the initial build
    });
  }

  String? userId;
// final InvitationController invitationController = Get.find<InvitationController>();
// final FriendController friendController = Get.find<FriendController>();
  final QuizController quizController = Get.find<QuizController>();

//============================== Right Function =======================
  void selected() async {
    final id = await SharePrefsHelper.getString(AppConstants.userId);
    userId = await SharePrefsHelper.getString(AppConstants.userId);
    setState(() {});
    if (quizController.invitationModel.value.quiz?.participantA?.fullName !=
        null) {
      timeScoreB();
    } else if (quizController.quizModel.value.participantA?.fullName != null) {
      timeScoreA();
    } else if (id.isNotEmpty &&
        id == quizController.invitationModel.value.quiz?.participantB?.id) {
      timeScoreB();
    } else if (id.isNotEmpty &&
        id == quizController.quizModel.value.participantB?.id) {
      timeScoreB();
    } else if (id.isNotEmpty &&
        id == quizController.invitationModel.value.quiz?.participantA?.id) {
      timeScoreA();
    } else if (id.isNotEmpty &&
        id == quizController.quizModel.value.participantA?.id) {
      timeScoreA();
    }

    // if (friendController.quizModel.value.participantA?.fullName != null) {
    //   quizController.quizModel.value = friendController.quizModel.value;
    //   quizController.quizModel.refresh();
    //   timeScoreA();
    // } else if (invitationController.invitationModel.value.quiz?.participantA?.fullName != null) {
    //   quizController.invitationModel.value = invitationController.invitationModel.value;
    //   quizController.invitationModel.refresh();
    //   timeScoreB();
    // } else if (quizController.invitationModel.value.quiz?.participantA?.fullName != null) {
    //   timeScoreB();
    // } else if (quizController.quizModel.value.participantA?.fullName != null) {
    //   timeScoreA();
    // }
  }

//   void initState() {
//     super.initState();

//     listenEvent();
//     selected();
//   }

//   final InvitationController invitationController =
//       Get.find<InvitationController>();

//   final FriendController friendController = Get.find<FriendController>();
//   final QuizController quizController = Get.find<QuizController>();

// //============================== Right Function =======================
//   selected() {
//     if (friendController.quizModel.value.participantA?.fullName != null) {
//       quizController.quizModel.value = friendController.quizModel.value;
//       quizController.quizModel.refresh();
//     //  friendController.quizModel.value = QuizModel();
//       timeScoreA();
//       return;
//     } else if (invitationController
//             .invitationModel.value.quiz?.participantA?.fullName !=
//         null) {
//       quizController.invitationModel.value =
//           invitationController.invitationModel.value;
//       quizController.invitationModel.refresh();
//       //invitationController.invitationModel.value = InvitationModel2();
//       timeScoreB();
//       return;
//     } else if (quizController
//             .invitationModel.value.quiz?.participantA?.fullName !=
//         null) {
//       timeScoreB();
//       return;
//     } else if (quizController.quizModel.value.participantA?.fullName != null) {
//       timeScoreA();
//       return;
//     } else {
//       return;
//     }
//   }

  //============================== Worng Answer List =======================

  List<Map<String, dynamic>> wrongAnswerList = [];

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

  Timer? _timer; // Define the Timer globally within your class

  void timeScoreA() {
    if (firstTime) {
      firstTime = false;
      readTime = DateConverter.parseTime(
          quizController.quizModel.value.questions![index].readTime!);
      answerTime = DateConverter.parseTime(
          quizController.quizModel.value.questions![index].answerTime!);
      if (mounted) setState(() {});
    }

    _timer
        ?.cancel(); // Ensure any previous timer is cancelled before starting a new one
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel(); // Prevent memory leaks if the widget is unmounted
        return;
      }

      setState(() {
        if (isReadTime) {
          if (readTime > 0) {
            readTime -= 1;
          } else {
            isReadTime = false; // Switch to answer time tracking
          }
        } else {
          if (answerTime > 0) {
            answerTime -= 1;
          } else {
            timer.cancel(); // Stop timer when the question time ends
            _handleQuestionCompletion(); // Handle the end of the question logic
          }
        }
      });
    });
  }

  void _handleQuestionCompletion() {
    if (index < quizController.quizModel.value.questions!.length - 1) {
      index++;
      isSubmit = false;
      isReadTime = true;
      readTime = DateConverter.parseTime(
          quizController.quizModel.value.questions![index].readTime!);
      answerTime = DateConverter.parseTime(
          quizController.quizModel.value.questions![index].answerTime!);
      timeScoreA(); // Restart timer for the next question
    } else {
      sendEvent(
        quizId: quizController.quizModel.value.quizId ?? "",
        participantId: quizController.quizModel.value.participantA?.id ?? "",
        score: totalScore,
        index: index,
        questionLength: quizController.quizModel.value.questions?.length ?? 0,
      );
      // Navigate to the success screen
      // Get.toNamed(AppRoutes.quizSuccess);
    }
  }

  @override
  void dispose() {
    _timer?.cancel(); // Clean up the timer when the widget is disposed
    super.dispose();
  }

  // void timeScoreA() {
  //   //bool firstTime = true;

  //   if (firstTime) {
  //     firstTime = false;
  //     readTime = DateConverter.parseTime(
  //         quizController.quizModel.value.questions![index].readTime!);
  //     answerTime = DateConverter.parseTime(
  //         quizController.quizModel.value.questions![index].answerTime!);
  //     if (mounted) {
  //       setState(() {});
  //     }
  //   }

  //   if (isReadTime) {
  //     Future.delayed(Duration(seconds: 1), () {
  //       if (readTime == 0) {
  //         isReadTime = false;
  //       }
  //       readTime -= 1;
  //       if (mounted) {
  //         setState(() {});
  //       }
  //       timeScoreA();
  //     });
  //   } else {
  //     Future.delayed(Duration(seconds: 1), () {
  //       if (mounted) {
  //         setState(() {
  //           if (answerTime == 0) {
  //             if (index <
  //                 quizController.quizModel.value.questions!.length - 1) {
  //               index += 1;
  //               isSubmit = false;
  //               isReadTime = true;
  //               readTime = DateConverter.parseTime(
  //                   quizController.quizModel.value.questions![index].readTime!);
  //               answerTime = DateConverter.parseTime(quizController
  //                   .quizModel.value.questions![index].answerTime!);
  //             } else {
  //               //  Get.toNamed(AppRoutes.quizSuccess);
  //               sendEvent(
  //                   quizId: quizController.quizModel.value.quizId ?? "",
  //                   participantId:
  //                       quizController.quizModel.value.participantA?.id ?? "",
  //                   score: totalScore,
  //                   index: index,
  //                   questionLength:
  //                       quizController.quizModel.value.questions?.length ?? 0);
  //               return;
  //             }
  //           }
  //           answerTime -= 1;
  //           timeScoreA();
  //         });
  //       }
  //     });
  //   }
  // }

  //======================= Participant A =======================
  void submitProcessPartA({
    required String result,
    required String option,
    required String answer,
  }) {
    if (!isSubmit) {
      isSubmit = true;

      // Change widget state safely after the current frame
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {});
        }

        debugPrint("===========Result=============>> $result");

        if (result == answer) {
          double time = DateConverter.parseTime(
            quizController.quizModel.value.questions![index].answerTime!,
          );
          double onTime = time - answerTime;
          double score = 20 - onTime;
          totalScore += score;

          if (option == "a") a = AppColors.green;
          if (option == "b") b = AppColors.green;
          if (option == "c") c = AppColors.green;
          if (option == "d") d = AppColors.green;
          if (option == "e") e = AppColors.green;
        } else {
          if (option == "a") a = AppColors.red;
          if (option == "b") b = AppColors.red;
          if (option == "c") c = AppColors.red;
          if (option == "d") d = AppColors.red;
          if (option == "e") e = AppColors.red;

          //=================== Save wrong answer ===================

          final questions = quizController.quizModel.value.questions;
          WrongAnswerModel wrongAnswerModel = WrongAnswerModel(
            mainId: questions?[index].mainId ?? '',
            questionId: questions?[index].questionId ?? '',
            performAnswer: result,
          );

          wrongAnswerList.add(wrongAnswerModel.toJson());
          if (mounted) {
            setState(() {});
          }
          debugPrint(
              "wrongAnswerList length ===========>>>>>>>>>>>>$wrongAnswerList");
        }

        // Show the correct answer
        final questions = quizController.quizModel.value.questions;
        if (questions != null) {
          final options = questions[index].options;
          if (answer == options?.optionA) a = AppColors.green;
          if (answer == options?.optionB) b = AppColors.green;
          if (answer == options?.optionC) c = AppColors.green;
          if (answer == options?.optionD) d = AppColors.green;
          if (answer == options?.optionE) e = AppColors.green;
        }

        // Send event after all state changes
        sendEvent(
          quizId: quizController.quizModel.value.quizId ?? "",
          participantId: quizController.quizModel.value.participantA?.id ?? "",
          score: totalScore,
          index: index,
          questionLength: quizController.quizModel.value.questions?.length ?? 0,
        );

        if (index < quizController.quizModel.value.questions!.length - 1) {
          Future.delayed(Duration(seconds: 1), () {
            index++;
            a = b = c = d = e = AppColors.primary;
            isSubmit = false;
            isReadTime = true;
            readTime = DateConverter.parseTime(
              quizController.quizModel.value.questions![index].readTime!,
            );
            answerTime = DateConverter.parseTime(
              quizController.quizModel.value.questions![index].answerTime!,
            );

            if (mounted) {
              setState(() {});
            }
          });
        } else {
          // Get.toNamed(AppRoutes.resultScreen);
        }
      });
    }
  }

  // void submitProcessPartA(
  //     {required String result,
  //     required String option,
  //     required String answer}) {
  //   if (!isSubmit) {
  //     isSubmit = true;
  //     if (mounted) {
  //       setState(() {});
  //     }
  //     debugPrint("========================>> $result");

  //     if (result == answer) {
  //       // ====================== Total Score ======================

  //       double time = DateConverter.parseTime(
  //           quizController.quizModel.value.questions![index].answerTime!);

  //       double onTime = time - answerTime;
  //       double score = 20 - onTime;

  //       totalScore += score;

  //       if (option == "a") {
  //         a = AppColors.green;
  //       } else if (option == "b") {
  //         b = AppColors.green;
  //       } else if (option == "c") {
  //         c = AppColors.green;
  //       } else if (option == "d") {
  //         d = AppColors.green;
  //       } else if (option == "e") {
  //         e = AppColors.green;
  //       }
  //     } else {
  //       if (option == "a") {
  //         a = AppColors.red;
  //       } else if (option == "b") {
  //         b = AppColors.red;
  //       } else if (option == "c") {
  //         c = AppColors.red;
  //       } else if (option == "d") {
  //         d = AppColors.red;
  //       } else if (option == "e") {
  //         e = AppColors.red;
  //       }
  //     }

  //     //===========================  Show Right Answer   =======================
  //     if (quizController.quizModel.value.questions != null) {
  //       String? dataA =
  //           quizController.quizModel.value.questions![index].options?.optionA;
  //       String? dataB =
  //           quizController.quizModel.value.questions![index].options?.optionB;
  //       String? dataC =
  //           quizController.quizModel.value.questions![index].options?.optionC;
  //       String? dataD =
  //           quizController.quizModel.value.questions![index].options?.optionD;
  //       String? dataE =
  //           quizController.quizModel.value.questions![index].options?.optionE;

  //       if (answer == dataA) {
  //         a = AppColors.green;
  //       } else if (answer == dataB) {
  //         b = AppColors.green;
  //       } else if (answer == dataC) {
  //         c = AppColors.green;
  //       } else if (answer == dataD) {
  //         d = AppColors.green;
  //       } else if (answer == dataE) {
  //         e = AppColors.green;
  //       }
  //     }

  //     if (mounted) {
  //       setState(() {});
  //     }

  //     sendEvent(
  //         quizId: friendController.quizModel.value.quizId ?? "",
  //         participantId:
  //             friendController.quizModel.value.participantA?.id ?? "",
  //         score: totalScore,
  //         index: index,
  //         questionLength:
  //             friendController.quizModel.value.questions?.length ?? 0);

  //     if (index < quizController.quizModel.value.questions!.length - 1) {
  //       Future.delayed(Duration(seconds: 1), () {
  //         index++;

  //         a = AppColors.primary;
  //         b = AppColors.primary;
  //         c = AppColors.primary;
  //         d = AppColors.primary;
  //         e = AppColors.primary;
  //         isSubmit = false;
  //         isReadTime = true;
  //         readTime = DateConverter.parseTime(
  //             quizController.quizModel.value.questions![index].readTime!);
  //         answerTime = DateConverter.parseTime(
  //             quizController.quizModel.value.questions![index].answerTime!);
  //         // timeScore();

  //         if (mounted) {
  //           setState(() {});
  //         }
  //       });
  //     } else {
  //       // Get.toNamed(AppRoutes.resultScreen);
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    //  debugPrint("whoAreYou: ${widget.whoAreYou}");
    return Obx(() {
      if (quizController.invitationModel.value.quiz?.participantA?.fullName !=
          null) {
        return buldParticipantB(context);
        // timeScoreB();
      } else if (quizController.quizModel.value.participantA?.fullName !=
          null) {
        return buldParticipantA(context);
        // timeScoreA();
      } else if (userId != null &&
          userId ==
              quizController.invitationModel.value.quiz?.participantB?.id) {
        return buldParticipantB(context);
        // timeScoreB();
      } else if (userId != null &&
          userId == quizController.quizModel.value.participantB?.id) {
        return buldParticipantB(context);
        // timeScoreB();
      } else if (userId != null &&
          userId ==
              quizController.invitationModel.value.quiz?.participantA?.id) {
        return buldParticipantA(context);
        //  timeScoreA();
      } else if (userId != null &&
          userId == quizController.quizModel.value.participantA?.id) {
        return buldParticipantA(context);
        // timeScoreA();
      } else {
        return Container();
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
                                      imageUrl: quizController.quizModel.value
                                                      .participantA?.image !=
                                                  null &&
                                              quizController
                                                  .quizModel
                                                  .value
                                                  .participantA!
                                                  .image!
                                                  .isNotEmpty
                                          ? "${ApiUrl.imageUrl}${quizController.quizModel.value.participantA?.image}"
                                          : AppConstants.unkown,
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
                                        text: quizController.quizModel.value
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
                                      imageUrl: quizController.quizModel.value
                                                      .participantB?.image !=
                                                  null &&
                                              quizController
                                                  .quizModel
                                                  .value
                                                  .participantB!
                                                  .image!
                                                  .isNotEmpty
                                          ? "${ApiUrl.imageUrl}${quizController.quizModel.value.participantB?.image}"
                                          : AppConstants.unkown,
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
                                        text: quizController.quizModel.value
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
                                    ? DateConverter.parseTime(quizController
                                        .quizModel
                                        .value
                                        .questions![index]
                                        .readTime!)
                                    : DateConverter.parseTime(quizController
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
                            text: quizController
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
                      text: quizController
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
                        option: quizController.quizModel.value.questions?[index]
                                .options?.optionA ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: quizController.quizModel.value
                                      .questions?[index].options?.optionA ??
                                  "",
                              option: "a",
                              answer: quizController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //================== B =================

                      CustomQuizRow(
                        color: b,
                        optionName: "B",
                        option: quizController.quizModel.value.questions?[index]
                                .options?.optionB ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: quizController.quizModel.value
                                      .questions?[index].options?.optionB ??
                                  "",
                              option: "b",
                              answer: quizController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //================== C =================
                      CustomQuizRow(
                        color: c,
                        optionName: "C",
                        option: quizController.quizModel.value.questions?[index]
                                .options?.optionC ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: quizController.quizModel.value
                                      .questions?[index].options?.optionC ??
                                  "",
                              option: "c",
                              answer: quizController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //================== D =================
                      CustomQuizRow(
                        color: d,
                        optionName: "D",
                        option: quizController.quizModel.value.questions?[index]
                                .options?.optionD ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: quizController.quizModel.value
                                      .questions?[index].options?.optionD ??
                                  "",
                              option: "d",
                              answer: quizController.quizModel.value
                                      .questions?[index].options?.answer ??
                                  "");
                        },
                      ),
                      //================== E =================
                      CustomQuizRow(
                        color: e,
                        optionName: "E",
                        option: quizController.quizModel.value.questions?[index]
                                .options?.optionE ??
                            "",
                        onTap: () {
                          submitProcessPartA(
                              result: quizController.quizModel.value
                                      .questions?[index].options?.optionE ??
                                  "",
                              option: "e",
                              answer: quizController.quizModel.value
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
    if (firstTime) {
      firstTime = false;
      readTime = DateConverter.parseTime(quizController
          .invitationModel.value.quiz!.questions![index].readTime!);
      answerTime = DateConverter.parseTime(quizController
          .invitationModel.value.quiz!.questions![index].answerTime!);
      if (mounted) setState(() {});
    }

    Timer.periodic(Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel(); // Prevent memory leaks if widget is unmounted
        return;
      }

      setState(() {
        if (isReadTime) {
          if (readTime > 0) {
            readTime -= 1;
          } else {
            isReadTime = false; // Switch to answer time tracking
          }
        } else {
          if (answerTime > 0) {
            answerTime -= 1;
          } else {
            timer.cancel(); // Stop timer when question time ends
            _handleQuestionCompletionA();
          }
        }
      });
    });
  }

  void _handleQuestionCompletionA() {
    if (index <
        quizController.invitationModel.value.quiz!.questions!.length - 1) {
      index++;
      isSubmit = false;
      isReadTime = true;
      readTime = DateConverter.parseTime(quizController
          .invitationModel.value.quiz!.questions![index].readTime!);
      answerTime = DateConverter.parseTime(quizController
          .invitationModel.value.quiz!.questions![index].answerTime!);
      timeScoreB(); // Restart timer for the next question
    } else {
      sendEvent(
        quizId: quizController.invitationModel.value.quizId ?? "",
        participantId:
            quizController.invitationModel.value.quiz?.participantB?.id ?? "",
        score: totalScore,
        index: index,
        questionLength:
            quizController.invitationModel.value.quiz?.questions?.length ?? 0,
      );
      // Navigate to success screen
      // Get.toNamed(AppRoutes.quizSuccess);
    }
  }

  // void timeScoreB() {
  //   //bool firstTime = true;

  //   if (firstTime) {
  //     firstTime = false;
  //     readTime = DateConverter.parseTime(quizController
  //         .invitationModel.value.quiz!.questions![index].readTime!);
  //     answerTime = DateConverter.parseTime(quizController
  //         .invitationModel.value.quiz!.questions![index].answerTime!);
  //     if (mounted) {
  //       setState(() {});
  //     }
  //   }

  //   if (isReadTime) {
  //     Future.delayed(Duration(seconds: 1), () {
  //       if (readTime == 0) {
  //         isReadTime = false;
  //       }
  //       readTime -= 1;
  //       if (mounted) {
  //         setState(() {});
  //       }
  //       timeScoreB();
  //     });
  //   } else {
  //     Future.delayed(Duration(seconds: 1), () {
  //       if (mounted) {
  //         setState(() {
  //           if (answerTime == 0) {
  //             if (index <
  //                 quizController.invitationModel.value.quiz!.questions!.length -
  //                     1) {
  //               index += 1;
  //               isSubmit = false;
  //               isReadTime = true;
  //               readTime = DateConverter.parseTime(quizController
  //                   .invitationModel.value.quiz!.questions![index].readTime!);
  //               answerTime = DateConverter.parseTime(quizController
  //                   .invitationModel.value.quiz!.questions![index].answerTime!);
  //             } else {
  //               // Get.toNamed(AppRoutes.quizSuccess);
  //               sendEvent(
  //                   quizId: quizController.invitationModel.value.quizId ?? "",
  //                   participantId: quizController
  //                           .invitationModel.value.quiz?.participantB?.id ??
  //                       "",
  //                   score: totalScore,
  //                   index: index,
  //                   questionLength: quizController
  //                           .invitationModel.value.quiz?.questions?.length ??
  //                       0);

  //               return;
  //             }
  //           }
  //           answerTime -= 1;
  //           timeScoreB();
  //         });
  //       }
  //     });
  //   }
  // }

//================================== PARTICIPANT B Point & Option ================================
  void submitProcessPartB({
    required String result,
    required String option,
    required String answer,
  }) {
    if (!isSubmit) {
      isSubmit = true;

      // Safely update the state after the current frame is built
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            // Update state after checking the answer
            debugPrint("========================>> $result");

            if (result == answer) {
              // Calculate score
              double time = DateConverter.parseTime(quizController
                  .invitationModel.value.quiz!.questions![index].answerTime!);
              double onTime = time - answerTime;
              double score = 20 - onTime;
              totalScore += score;

              // Set correct option color
              _setOptionColor(option, AppColors.green);
            } else {
              // Set incorrect option color
              _setOptionColor(option, AppColors.red);

              //=================== Save wrong answer ===================

              final questions =
                  quizController.invitationModel.value.quiz?.questions;
              WrongAnswerModel wrongAnswerModel = WrongAnswerModel(
                mainId: questions?[index].mainId ?? '',
                questionId: questions?[index].questionId ?? '',
                performAnswer: result,
              );

              wrongAnswerList.add(wrongAnswerModel.toJson());
              if (mounted) {
                setState(() {});
              }
              debugPrint(
                  "wrongAnswerList length ===========>>>>>>>>>>>>$wrongAnswerList");
            }

            // Show the correct answer
            _highlightCorrectAnswer(answer);

            // Send event data
            sendEvent(
              quizId: quizController.invitationModel.value.quizId ?? "",
              participantId:
                  quizController.invitationModel.value.quiz?.participantB?.id ??
                      "",
              score: totalScore,
              index: index,
              questionLength: quizController
                      .invitationModel.value.quiz?.questions?.length ??
                  0,
            );
          });
        }

        // Handle the next question with a delay
        if (index <
            quizController.invitationModel.value.quiz!.questions!.length - 1) {
          Future.delayed(Duration(seconds: 1), () {
            if (mounted) {
              setState(() {
                index++;
                _resetOptionColors();
                isSubmit = false;
                isReadTime = true;
                readTime = DateConverter.parseTime(quizController
                    .invitationModel.value.quiz!.questions![index].readTime!);
                answerTime = DateConverter.parseTime(quizController
                    .invitationModel.value.quiz!.questions![index].answerTime!);
              });
            }
          });
        } else {
          // Navigate to result screen
          // Get.toNamed(AppRoutes.resultScreen);
        }
      });
    }
  }

// Utility function to set option colors
  void _setOptionColor(String option, Color color) {
    if (option == "a") a = color;
    if (option == "b") b = color;
    if (option == "c") c = color;
    if (option == "d") d = color;
    if (option == "e") e = color;
  }

// Utility function to highlight the correct answer
  void _highlightCorrectAnswer(String answer) {
    final options =
        quizController.invitationModel.value.quiz!.questions![index].options;
    if (answer == options?.optionA) a = AppColors.green;
    if (answer == options?.optionB) b = AppColors.green;
    if (answer == options?.optionC) c = AppColors.green;
    if (answer == options?.optionD) d = AppColors.green;
    if (answer == options?.optionE) e = AppColors.green;
  }

// Utility function to reset option colors
  void _resetOptionColors() {
    a = AppColors.primary;
    b = AppColors.primary;
    c = AppColors.primary;
    d = AppColors.primary;
    e = AppColors.primary;
  }

  // void submitProcessPartB(
  //     {required String result,
  //     required String option,
  //     required String answer}) {
  //   if (!isSubmit) {
  //     isSubmit = true;
  //     if (mounted) {
  //       setState(() {});
  //     }
  //     debugPrint("========================>> $result");

  //     if (result == answer) {
  //       // ====================== Total Score ======================

  //       double time = DateConverter.parseTime(invitationController
  //           .invitationModel.value.quiz!.questions![index].answerTime!);

  //       double onTime = time - answerTime;
  //       double score = 20 - onTime;

  //       totalScore += score;

  //       if (option == "a") {
  //         a = AppColors.green;
  //       } else if (option == "b") {
  //         b = AppColors.green;
  //       } else if (option == "c") {
  //         c = AppColors.green;
  //       } else if (option == "d") {
  //         d = AppColors.green;
  //       } else if (option == "e") {
  //         e = AppColors.green;
  //       }
  //     } else {
  //       if (option == "a") {
  //         a = AppColors.red;
  //       } else if (option == "b") {
  //         b = AppColors.red;
  //       } else if (option == "c") {
  //         c = AppColors.red;
  //       } else if (option == "d") {
  //         d = AppColors.red;
  //       } else if (option == "e") {
  //         e = AppColors.red;
  //       }
  //     }

  //     //===========================  Show Right Answer   =======================
  //     if (invitationController.invitationModel.value.quiz!.questions != null) {
  //       String? dataA = invitationController
  //           .invitationModel.value.quiz!.questions![index].options?.optionA;
  //       String? dataB = invitationController
  //           .invitationModel.value.quiz!.questions![index].options?.optionB;
  //       String? dataC = invitationController
  //           .invitationModel.value.quiz!.questions![index].options?.optionC;
  //       String? dataD = invitationController
  //           .invitationModel.value.quiz!.questions![index].options?.optionD;
  //       String? dataE = invitationController
  //           .invitationModel.value.quiz!.questions![index].options?.optionE;

  //       if (answer == dataA) {
  //         a = AppColors.green;
  //       } else if (answer == dataB) {
  //         b = AppColors.green;
  //       } else if (answer == dataC) {
  //         c = AppColors.green;
  //       } else if (answer == dataD) {
  //         d = AppColors.green;
  //       } else if (answer == dataE) {
  //         e = AppColors.green;
  //       }
  //     }

  //     if (mounted) {
  //       setState(() {});
  //     }
  //     sendEvent(
  //         quizId: invitationController.invitationModel.value.quizId ?? "",
  //         participantId: invitationController
  //                 .invitationModel.value.quiz?.participantB?.id ??
  //             "",
  //         score: totalScore,
  //         index: index,
  //         questionLength: invitationController
  //                 .invitationModel.value.quiz?.questions?.length ??
  //             0);

  //     if (index <
  //         invitationController.invitationModel.value.quiz!.questions!.length -
  //             1) {
  //       Future.delayed(Duration(seconds: 1), () {
  //         index++;

  //         a = AppColors.primary;
  //         b = AppColors.primary;
  //         c = AppColors.primary;
  //         d = AppColors.primary;
  //         e = AppColors.primary;
  //         isSubmit = false;
  //         isReadTime = true;
  //         readTime = DateConverter.parseTime(invitationController
  //             .invitationModel.value.quiz!.questions![index].readTime!);
  //         answerTime = DateConverter.parseTime(invitationController
  //             .invitationModel.value.quiz!.questions![index].answerTime!);
  //         // timeScore();

  //         if (mounted) {
  //           setState(() {});
  //         }
  //       });
  //     } else {
  //       // Get.toNamed(AppRoutes.resultScreen);
  //     }
  //   }
  // }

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
                                          ? "${ApiUrl.imageUrl}${quizController.invitationModel.value.quiz?.participantB?.image}"
                                          : AppConstants.unkown,
                                      //  invitationController.invitationModel.value.quiz?.participantB?.image??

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
                                        text: quizController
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
                            CustomImage(
                              imageSrc: AppIcons.vsIcon,
                            ),

                            ///================== 2nd Person =================
                            Column(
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
                                          ? "${ApiUrl.imageUrl}${quizController.invitationModel.value.quiz?.participantA?.image}"
                                          : AppConstants.unkown,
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
                                        text: quizController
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
                                    ? DateConverter.parseTime(quizController
                                        .invitationModel
                                        .value
                                        .quiz!
                                        .questions![index]
                                        .readTime!)
                                    : DateConverter.parseTime(quizController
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
                            text: quizController.invitationModel.value.quiz
                                    ?.questions?.length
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
                      text: quizController.invitationModel.value.quiz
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
                        option: quizController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionA ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.optionA ??
                                "",
                            option: "a",
                            answer: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      //================== B =================
                      CustomQuizRow(
                        color: b,
                        optionName: "B",
                        option: quizController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionB ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.optionB ??
                                "",
                            option: "b",
                            answer: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      //================== C =================
                      CustomQuizRow(
                        color: c,
                        optionName: "C",
                        option: quizController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionC ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.optionC ??
                                "",
                            option: "c",
                            answer: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      //================== D =================
                      CustomQuizRow(
                        color: d,
                        optionName: "D",
                        option: quizController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionD ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.optionD ??
                                "",
                            option: "d",
                            answer: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.answer ??
                                "",
                          );
                        },
                      ),
                      //================== E =================
                      CustomQuizRow(
                        color: e,
                        optionName: "E",
                        option: quizController.invitationModel.value.quiz
                                ?.questions?[index].options?.optionE ??
                            "",
                        onTap: () {
                          submitProcessPartB(
                            result: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.optionE ??
                                "",
                            option: "e",
                            answer: quizController.invitationModel.value.quiz
                                    ?.questions?[index].options?.answer ??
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

    if (!isFinish) {
      if (quizController.quizModel.value.participantA != null) {
        if (
            // status == AppStrings.finish &&
            index + 1 == quizController.quizModel.value.questions!.length) {
          debugPrint(
              "=======================>> Participant A Finish with Send Response");
          sendResult(
            quizId: quizController.quizModel.value.quizId ?? '',
            participantId:
                quizController.quizModel.value.participantA?.id ?? '',
          );
          isFinish = true;
          if (mounted) {
            setState(() {});
          }
        }
      } else {
        if (
            //status == AppStrings.finish &&
            index + 1 ==
                quizController.invitationModel.value.quiz!.questions!.length) {
          debugPrint(
              "=======================>> Participant B Finish with Send Response");
          sendResult(
            quizId: quizController.invitationModel.value.quiz?.quizId ?? "",
            participantId:
                quizController.invitationModel.value.quiz?.participantB?.id ??
                    "",
          );
          isFinish = true;
          if (mounted) {
            setState(() {});
          }
        }
      }
    } else {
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
      "_quizId": quizController.invitationModel.value.quizId ??
          quizController.quizModel.value.quizId ??
          "", // Ensure quizId is a string
      "participantId":
          participantId.toString(), // Ensure participantId is a string
      "score": totalScore.toInt(), // Ensure score is an integer
      "failedQuestions": wrongAnswerList.map((item) {
        return {
          "_mainId": item["mainId"]?.toString() ??
              '', // Convert to string, fallback to empty string
          "questionId": item["questionId"]?.toString() ?? '',
          "performAnswer": item["performAnswer"]?.toString() ?? '',
        };
      }).toList(), // Convert the list to JSON-compatible format
    };

    var response =
        await ApiClient.postData(ApiUrl.submitQuiz, jsonEncode(body));

    if (response.statusCode == 200) {
      if (response.body["status"] == "success") {
        quizController.finalResultModel.value =
            FinalResultModel.fromJson(response.body["data"]);
        quizController.finalResultModel.refresh();
        debugPrint("Final Result ${quizController.finalResultModel.value}");

        // isFinish = true;
        // if (mounted) {
        //   setState(() {});
        // }

        Get.offAllNamed(AppRoutes.quizSuccess);
      } else {
        finishQuiz();
      }
    } else {
      ApiChecker.checkApi(response);
    }
  }

  //========================== Finish Quiz Lisener ================================

  finishQuiz() async {
    debugPrint("Final Result Socket===========>>>>>>>>>>>>");
    SocketApi.socket.on("get-result", (dynamic value) async {
      debugPrint("Final Result Socket===========>>>>>>>>>>>>$value");

      Map<String, dynamic> getresponse = await value;

      quizController.finalResultModel.value =
          FinalResultModel.fromJson(getresponse);

      quizController.finalResultModel.refresh();

      debugPrint(
          "Final Result Socket===========>>>>>>>>>>>>${quizController.finalResultModel.value}");

      if (quizController.finalResultModel.value.result != null) {
        // isFinish = true;
        // if (mounted) {
        //   setState(() {});
        // }
        Get.toNamed(AppRoutes.quizSuccess);
      }

      if (mounted) {
        setState(() {});
      }
    });
  }
}
