// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/nav_bar/nav_bar.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/inner_widget/custom_leader_row.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/inner_widget/custom_score_image.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/leader_board_controller/leader_board_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LeaderBoardScreen extends StatelessWidget {
  LeaderBoardScreen({super.key});

  final LeaderBoardController controller = Get.find<LeaderBoardController>();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(appBarContent: AppStrings.leaderBoard, icon: Icons.menu,),
      body: SingleChildScrollView(
        child: Obx(
          () {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  ///================ Tab bar ===========
                  Container(
                    height: 50.h,
                    width: screenWidth,
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 6,
                        right: 6,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                            controller.tabNamelist.length, (index) {
                          return GestureDetector(
                            onTap: () {
                              controller.currentIndex.value = index;
                              controller.update();
                            },
                            child: Container(
                              alignment: Alignment.center,
                              height: 40.h,
                              width: screenWidth / 2.6,
                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.all(Radius.circular(16)),
                                color:
                                controller.currentIndex.value == index
                                    ? AppColors.primary
                                    : AppColors.white.withOpacity(0),
                              ),
                              child: CustomText(
                                text: controller.tabNamelist[index],
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.white,
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                  if(controller.currentIndex.value == 0)
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CustomImage(imageSrc: AppImages.rankmember),
                      Positioned(
                          top: 40.h,
                          left: 20.h,
                          child: CustomScoreImage(
                              name: "Ruben Geidt", score: "1,469 XP")),
                      Positioned(
                          top: 70.h,
                          right: 20.h,
                          child: CustomScoreImage(
                              name: "Ruben Geidt", score: "1,469 XP")),
                      Positioned(
                          top: 10.h,
                          right: 50.h,
                          left: 50.h,
                          child: CustomScoreImage(
                              name: "Ruben Geidt", score: "1,469 XP")),

                      Positioned(
                        left: 0,
                        right: 0,
                        top: 310.h,
                        child: Container(
                          // height: double.infinity,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.lightBlue,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 20.h),
                            child: Column(
                              children:
                              List.generate(3, (_) => CustomLeaderRow()),
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                  if(controller.currentIndex.value == 1)
                    SizedBox(height: 20.h,),
                  if(controller.currentIndex.value == 1)   Container(
                    height: screenHeight,
                    width: screenWidth,
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20.h),
                      child: Column(
                        children: List.generate(6, (_) => CustomLeaderRow()),
                      ),
                    ),
                  ),

                ],
              ),
            );
          }
        ),
      ), 
      bottomNavigationBar: NavBar(currentIndex: 2),
    );
  }


}




