// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/general_error.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_controller/friend_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/inner_widget/custom_friend_row.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class FriendScreen extends StatelessWidget {
  FriendScreen({super.key});

  final FriendController friendController = Get.find<FriendController>(); 
  final QuizController quizController = Get.find<QuizController>();

  @override
  Widget build(BuildContext context) {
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
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 10,
                right: 10,
              ),
              child: Column(  // Removed Expanded here
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: AppColors.white,
                        ),
                      ),
                      CustomText(
                        text: AppStrings.friends,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                      IconButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.friendSearchScreen);
                        },
                        icon: Icon(
                          Icons.search,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40.h),
                  Container(
                    height: MediaQuery.sizeOf(context).height,
                    width: MediaQuery.sizeOf(context).width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(30)),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.center,
                        colors: [
                          AppColors.primary,
                          AppColors.white.withOpacity(0.6),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 140.h),
                      child: Obx(() {
                        switch (friendController.status.value) {
                          case Status.loading:
                            return Center(child: CustomLoader());
                          case Status.internetError:
                            return GeneralErrorScreen(
                                onTap: () =>
                                    friendController.getAllFriends());
                          case Status.error:
                            return GeneralErrorScreen(
                                onTap: () =>
                                    friendController.getAllFriends());
                          case Status.completed:
                            return ListView(
                              shrinkWrap: true,
                              padding: EdgeInsets.only(top: 20),
                              children: List.generate(
                                friendController.friendList.length,
                                (index) { 
                                  final friend = friendController.friendList[index];
                                  return CustomFriendRow(  
                                    countryFlag: friend.friendId?.country?.flagUrl,
                                    imageUrl: friend.friendId?.image??AppConstants.unkown,  
                                    name: friend.friendId?.fullName??'',  
                                    position: "${friend.friendId?.rank??0}",  
                                    xp: "${friend.friendId?.xp??0} XP", 
                                    playButtonOnTap: () {
                                       quizController.playFriend(
                                        friendId: friend.friendId?.id ?? '',
                                      );
                                    },
                                  );
                                },
                              ),
                            );
                          default:
                            return SizedBox(); // Handle other cases
                        }
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
