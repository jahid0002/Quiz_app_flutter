// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/nav_bar/nav_bar.dart';
import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/inner_widget/invaitation_card.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class InvaitationScreen extends StatelessWidget {
  InvaitationScreen({super.key});

  final QuizController invitationController =
      Get.find<QuizController>();
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.primary,
      body: Obx(
        () {
          return Stack(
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
              Padding(
                padding: const EdgeInsets.only(
                  top: 40,
                  left: 10,
                  right: 10,
                ),
                child: Column(
                  children: [
                    //========= App Bar ===========//
                    Center(
                      child: CustomText(
                        text: AppStrings.invitedList,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                    SizedBox(height: 40),
                    //===================== body ======================//

                    Expanded(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: MediaQuery.sizeOf(context).height,
                            width: MediaQuery.sizeOf(context).width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30),
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.center,
                                colors: [
                                  AppColors.white,
                                  AppColors.primary,
                                  // AppColors.white
                                ],
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: invitationController.invitationList.isEmpty
                                  ? Center(
                                      child: CustomText(
                                        text: "No Invitations",
                                        fontSize: 20.w,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.neutral,
                                      ),
                                    )
                                  : ListView(
                                      shrinkWrap: true,
                                      // crossAxisAlignment: CrossAxisAlignment.center,
                                      children: List.generate(
                                        invitationController
                                            .invitationList.length,
                                        (index) { 
                                          final data = invitationController
                                              .invitationList[index];
                                          return CustomInvaitationCard(
                                          possition: "",
                                          name: data.quiz?.participantA?.fullName??'',
                                          score: data.quiz?.participantA?.rank??"New",
                                          image: data.quiz?.participantA?.image !=
                                                  null &&
                                             
                                                  data.quiz!.participantA!
                                                  .image!
                                                  .isNotEmpty
                                          ? "${data.quiz?.participantA?.image}"
                                          : AppConstants.unkown,
                                          flag: data.quiz?.participantA?.country?.flagUrl ?? AppConstants.bdFlag,
                                          acceptInvaitationButton: () { 
                                            invitationController.sendEvent(data: data);
                                          },
                                          rejectInvaitationButton: () { 
                                            invitationController.rejectInvitationEvent(id: data.quizId??"", quizId: data.quiz?.quizId??"");
                                          },
                                        );
                                        }
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          );
        },
      ),
      bottomNavigationBar: NavBar(currentIndex: 4),
    );
  }
}
