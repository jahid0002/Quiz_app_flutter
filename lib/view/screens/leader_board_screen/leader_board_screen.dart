// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/nav_bar/nav_bar.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/inner_widget/custom_leader_row.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/inner_widget/custom_score_image.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/leader_board_controller/leader_board_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:html/parser.dart' as html;

class LeaderBoardScreen extends StatelessWidget {
  LeaderBoardScreen({super.key});

  final LeaderBoardController controller = Get.find<LeaderBoardController>();
  final QuizController quizController = Get.find<QuizController>();
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        appBarContent: AppStrings.leaderBoard,
        icon: Icons.menu,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          controller: scrollController,
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              ///================ Tab bar ===========
              Column(
                children: [
                  // SizedBox(
                  //   height: 100.h,
                  // ),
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
                      child: Obx(() {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(controller.tabNamelist.length,
                              (index) {
                            return GestureDetector(
                              onTap: () {
                                controller.currentIndex.value = index;
                                controller.update();
                                controller.getLeaderBoardData();
                              },
                              child: Container(
                                alignment: Alignment.center,
                                height: 40.h,
                                width: screenWidth / 2.6,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(16)),
                                  color: controller.currentIndex.value == index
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
                        );
                      }),
                    ),
                  ),
                ],
              ),

              //  =================================== Weekly Screen ================================
              Obx(() {
                switch (controller.rxRequestStatus.value) {
                  case Status.loading:
                    return CustomLoader();

                  case Status.error:
                    return CustomLoader();

                  case Status.internetError:
                    return CustomLoader();
                  case Status.completed:
                    return Column(children: [
                      //================== Weekly Screen =================
                      if (controller.currentIndex.value == 0)
                        controller.leaderBoardModelList.isEmpty
                            ? SizedBox()
                            : weeklyScreen(),
                      //================= Monthly Screen ================
                      if (controller.currentIndex.value == 1)
                        monthlyScreen(
                          size,
                        ),
                    ]);
                }
              })
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavBar(currentIndex: 3),
    );
  }

  Widget weeklyScreen() {
    int size = 65;
    return SizedBox(
      height: 650.h,
      child: ListView(
        physics: AlwaysScrollableScrollPhysics(),
        controller: scrollController,
        shrinkWrap: true,
        children: [
          SizedBox(height: 150.h),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: CustomImage(
                  imageSrc: AppImages.rankmember,
                ),
              ),
              //================ 2nd Possition ===================
              controller.leaderBoardModelList.length < 2
                  ? SizedBox()
                  : Positioned(
                      top: -80.h,
                      left: 50.h,
                      child: CustomScoreImage(
                        /// countryFlag: ,
                        imageSrc:
                            controller.leaderBoardModelList[1].userId?.image ??
                                "",
                        name: controller
                                .leaderBoardModelList[1].userId?.fullName ??
                            "",
                        score:
                            "${controller.leaderBoardModelList[1].xp ?? '0'} XP",
                        height: size.w,
                        width: size.w,
                      ),
                    ),
              //================ 3rd Possition ===================
              controller.leaderBoardModelList.length < 3
                  ? SizedBox()
                  : Positioned(
                      top: -50.h,
                      right: 50.h,
                      child: CustomScoreImage(
                        imageSrc:
                            controller.leaderBoardModelList[2].userId?.image ??
                                "",
                        name: controller
                                .leaderBoardModelList[2].userId?.fullName ??
                            "",
                        score:
                            "${controller.leaderBoardModelList[2].xp ?? '0'} XP",
                        height: size.w,
                        width: size.w,
                      ),
                    ),
              //================ 1st Possition ===================
              Positioned(
                top: -110.h,
                // right: 50.h,
                left: 150.h,
                child: CustomScoreImage(
                  imageSrc:
                      controller.leaderBoardModelList[0].userId?.image ?? "",
                  name:
                      controller.leaderBoardModelList[0].userId?.fullName ?? "",
                  score: "${controller.leaderBoardModelList[0].xp ?? '0'} XP",
                  height: size.w,
                  width: size.w,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          controller.leaderBoardModelList.length <= 3
              ? SizedBox()
              : Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.lightBlue,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10, vertical: 20.h),
                    child: Column(
                      children: List.generate(
                          controller.leaderBoardModelList.length, (index) {
                        //  int i = index + 3;
                        final data = controller.leaderBoardModelList[index];
                        return index == 0 || index == 1 || index == 2
                            ? SizedBox()
                            : CustomLeaderRow(
                                image: data.userId?.image ?? "",
                                name: data.userId?.fullName ?? '',
                                xp: '${data.xp ?? '0'} XP',
                                rank: "${index + 1}", // '${data.rank}',
                                countryImage:
                                    data.userId?.country?.flagUrl ?? '',
                              );
                      }),
                    ),
                  ),
                ),
          SizedBox(height: 40.h),
        ],
      ),
    );
  }

//========================================= Monthly Screen ================================
  Widget monthlyScreen(
    Size size,
  ) {
    return Column(
      children: [
        SizedBox(height: 20.h),
        Container(
          height: size.height -
              200.h, // Adjusted for additional SizedBox at the bottom
          width: size.width,
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20.h),
            child: controller.isFirstDayOfMonth.value
                ? showLeaderboardMessage()
                : ListView(
                    physics: AlwaysScrollableScrollPhysics(),
                    controller: scrollController,
                    shrinkWrap: true,
                    children: List.generate(
                        controller.leaderBoardModelList.length, (index) {
                      final data = controller.leaderBoardModelList[index];
                      return CustomLeaderRow(
                        image: data.userId?.image ?? "",
                        name: data.userId?.fullName ?? '',
                        xp: '${data.xp ?? '0'} XP',
                        rank: '${data.rank}',
                        countryImage: data.userId?.country?.flagUrl ?? '',
                      );
                    }),
                  ),
          ),
        ),
        SizedBox(height: 220.h),
      ],
    );
  }

  showLeaderboardMessage() {
    String htmlContent = controller.leaderBroadMessageModel.value.message ?? '';
    String textContent = html.parse(htmlContent).body?.text ?? '';
    return Center(
        child: CustomText(
      maxLines: 10,
      text: textContent,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: AppColors.neutral,
      textAlign: TextAlign.justify,
    ));
  }
}
