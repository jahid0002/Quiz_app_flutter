// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_popupmenu_button/custom_popupmenu_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text_field/custom_text_field.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_controller/friend_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/inner_widget/custom_friend_row.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class FriendSearchScreen extends StatelessWidget {
  FriendSearchScreen({super.key});
  final FriendController friendController = Get.find();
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
            top: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 10,
                right: 10,
              ),
              child: Obx(
                      () {
                  return Column(
                    children: [
                      CustomAppBar(appBarContent: AppStrings.findYourOpponent),
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: CustomTextField(
                              fillColor: AppColors.white,
                              fieldBorderColor: AppColors.white,
                              hintStyle: TextStyle(color: AppColors.grey_1),
                              hintText: AppStrings.searchFriends,
                              focusNode: FocusNode(),
                              prefixIcon: Icon(
                                Icons.search,
                                size: 28,
                                color: AppColors.grey_1,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          Expanded(
                            flex: 2,
                            child: Container(
                              height: 52.h,
                              width: 100.w,
                              decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  CustomText(
                                    text: friendController.currentCetagory.value,
                                    fontSize: 14.w,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.neutral,
                                  ),
                                  CustomPopupmenuButton(
                                    onChanged: (value) {
                                      friendController.currentCetagory.value = value;
                                    },
                                    items: friendController.cetagoryList,
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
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
                              AppColors.white.withOpacity(0.6)
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 80.h),
                          child: ListView(
                            shrinkWrap: true,
                            padding: EdgeInsets.only(top: 20),
                            children: List.generate(2, (index) {
                              return CustomFriendRow();
                            }),
                          ),
                        ),
                      ),
                    ],
                  );
                }
              ),
            ),
          )
        ],
      ),
      //bottomNavigationBar: NavBar(currentIndex: 3),
    );
  }
}
