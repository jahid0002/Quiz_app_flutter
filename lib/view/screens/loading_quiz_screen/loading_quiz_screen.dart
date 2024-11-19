// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_controller/friend_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invitation_controller/invitation_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class LoadingQuizScreen extends StatefulWidget {
  const LoadingQuizScreen({super.key, required this.whoAreYou});

  final String whoAreYou;

  

  @override
  State<LoadingQuizScreen> createState() => _LoadingQuizScreenState();
}

class _LoadingQuizScreenState extends State<LoadingQuizScreen> { 
  final FriendController friendController = Get.find<FriendController>();
  final InvitationController invitationController =
      Get.find<InvitationController>();
  @override
  void initState() {
    super.initState();
    if (widget.whoAreYou == AppStrings.participantB) { 
      invitationController.startQuiz();
    } else {
      Future.delayed(Duration(seconds: 3), () {
        Get.toNamed(AppRoutes.partnerScreen);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GestureDetector(
            onTap: () {
            //  Get.toNamed(AppRoutes.partnerScreen);
            },
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: SvgPicture.asset(
                AppImages.loadingquizimage,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 150,
            child: Center(
              child: CustomLoader(),
            ),
          ),
        ],
      ),
    );
  }
}
