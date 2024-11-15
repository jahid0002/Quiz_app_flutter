// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/book_categorise_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/invaitation_screen/invaitation_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/leader_board_screen/leader_board_screen.dart';
import 'package:flutter_project_quiz_app/view/screens/question_history_screen/question_history_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors/app_colors.dart';

class NavBar extends StatefulWidget {
  final int currentIndex;

  const NavBar({required this.currentIndex, super.key});

  @override
  State<NavBar> createState() => _UserNavBarState();
}

class _UserNavBarState extends State<NavBar> {
  late int bottomNavIndex;

  final List<String> selectedIcon = [
    AppIcons.homeIcon,
    AppIcons.question,
    AppIcons.leaderboard,
    AppIcons.invitaionIcon,
  ];
  final List<String> unselectedIcon = [
    AppIcons.homeIcon,
    AppIcons.question,
    AppIcons.leaderboard,
    AppIcons.invitaionIcon,
  ];

  final List<String> userNavText = [
    AppStrings.singUp,
    AppStrings.singUp,
    AppStrings.singUp,
    AppStrings.singUp,
  ];

  @override
  void initState() {
    bottomNavIndex = widget.currentIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 70,
          width: MediaQuery.sizeOf(context).width,
          decoration: BoxDecoration(
            color: Color(0xffEEF6FF),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  selectedIcon.length,
                      (index) => Row(
                    children: [
                      InkWell(
                        onTap: () => onTap(index),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            index == bottomNavIndex
                                ? Card(
                              elevation: 100,
                              shadowColor: AppColors.brinkPink,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(100.r),
                              ),
                              color: Colors.transparent,
                              child: Container(
                                height: 45.h,
                                width: 45.w,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius:
                                  BorderRadius.circular(100.r),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: SvgPicture.asset(
                                    selectedIcon[index],
                                    height: 24.h,
                                    width: 24.w,
                                    // ignore: deprecated_member_use
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                            )
                                : SvgPicture.asset(
                              unselectedIcon[index],
                              height: 24.h,
                              width: 24.w,
                              // ignore: deprecated_member_use
                              color: AppColors.neutral03,
                            ),
                           /* SizedBox(height: 4.h),
                            index == bottomNavIndex
                                ? const SizedBox()
                                : CustomText(
                              text: userNavText[index],
                              color: AppColors.neutral03,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.w,
                            ),*/
                          ],
                        ),
                      ),
                      index == 1? SizedBox(width: 60.w): SizedBox()
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: -40.h,
          left: 0,
          right: 0,
          child: Column(
            children: [
              Stack(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(AppRoutes.homeScreen);
                    },
                    child: Container(
                      // padding: EdgeInsets.symmetric(horizontal: 20.w),
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Color(0xffEEF6FF),
                            width: 6,
                          )),
                      child: Icon(
                        Icons.home,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }

  void onTap(int index) {
    if (index != bottomNavIndex) {
      switch (index) {
        case 0:
          Get.offAll(() => BookCategoriseScreen());
          break;
        case 1:
          Get.to(() => QuestionHistoryScreen());
          break;
        case 2:
          Get.to(() => LeaderBoardScreen());
          break;
        case 3:
          Get.to(() => InvaitationScreen());
          break;
      }
    }
  }
}
