// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text_field/custom_text_field.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/friend_controller/friend_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/inner_widget/custom_drop.dart';
import 'package:flutter_project_quiz_app/view/screens/friend_screen/inner_widget/custom_friend_row.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class FriendSearchScreen extends StatelessWidget {
  FriendSearchScreen({super.key});
  final QuizController friendController = Get.find<QuizController>(); 
    final FriendController controller = Get.find<FriendController>();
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
              child: Obx(() {
                return Column(
                  children: [
                    CustomAppBar(appBarContent: AppStrings.findYourOpponent),
                    Container(
                      height: 50.h,
                      width: MediaQuery.sizeOf(context).width,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: CustomDrop(),
                          ),
                          Expanded(
                            flex: 4,
                            child: CustomTextField(
                              textEditingController:
                                  friendController.searchController.value,
                              fillColor: AppColors.white,
                              fieldBorderColor: AppColors.white,
                              hintStyle: TextStyle(color: AppColors.grey_1),
                              hintText: AppStrings.searchFriends,
                              focusNode: FocusNode(),
                              onChanged: (p0) {
                                if (p0.isNotEmpty) {
                                  friendController.searchFriend(
                                      searchValue: p0);
                                } else {
                                  friendController.searchList.clear();
                                }
                                friendController.searchController.refresh();
                              },
                            ),
                          ),
                        ],
                      ),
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
                        child: friendController.searchList.isNotEmpty
                            ? ListView(
                                shrinkWrap: true,
                                padding: EdgeInsets.only(top: 20),
                                children: List.generate(
                                    friendController.searchList.length,
                                    (index) {
                                  final data =
                                      friendController.searchList[index];
                                  return controller.currentIndex.value == index && controller.isLoading.value ? CustomFriendRow(  
                                    loadingAddFriend:  true,
                                      countryFlag: data.country?.flagUrl,
                                    xp: "${data.xp ?? 0} XP",
                                    position: "${data.rank ?? 0}",
                                    name: data.fullName,
                                    imageUrl: data.image, 
                                    isPlayFriend: false,
                                  //  countryFlag: AppConstants.bdFlag,
                                    //  data.country?.flagUrl ?? AppIcons.flag1,
                                    playButtonOnTap: () {
                                      controller.addFriend(friendId:friendController.searchList[index].id ?? "" , index: index);
                                    },
                                  ): CustomFriendRow(  
                                    loadingAddFriend:  false,
                                      countryFlag: data.country?.flagUrl,
                                    xp: "${data.xp ?? 0} XP",
                                    position: "${data.rank ?? 0}",
                                    name: data.fullName,
                                    imageUrl: data.image, 
                                    isPlayFriend: false,
                                  //  countryFlag: AppConstants.bdFlag,
                                    //  data.country?.flagUrl ?? AppIcons.flag1,
                                    playButtonOnTap: () {
                                      controller.addFriend(friendId: friendController.searchList[index].id ?? "" , index: index);
                                    },
                                  ) ;
                                }),
                              )
                            : friendController
                                    .searchController.value.text.isNotEmpty
                                ? Center(
                                    child: CustomText(
                                    text: "Not Found",
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.neutral03,
                                  ))
                                : Center(
                                    child: CustomText(
                                      text: "Search your friend",
                                      fontSize: 20,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.neutral03,
                                    ),
                                  ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          )
        ],
      ),
      //bottomNavigationBar: NavBar(currentIndex: 3),
    );
  }
}
