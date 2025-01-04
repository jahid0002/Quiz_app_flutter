// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/utils/ToastMsg/toast_message.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/general_error.dart';
import 'package:flutter_project_quiz_app/view/components/nav_bar/nav_bar.dart';
import 'package:flutter_project_quiz_app/view/screens/1v1_screen/one_vs_one_controller/one_vs_one_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/inner_widget/custom_home_appbar.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/inner_widget/custom_home_card.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/inner_widget/custom_home_row.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/inner_widget/home_shimmer.dart';
import 'package:flutter_project_quiz_app/view/screens/quiz_screen/quiz_controller/quiz_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_controller/profile_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/1v1_screen/wait_for_opponent_screen/wait_for_opponent_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ProfileController profileController = Get.find<ProfileController>();
  final QuizController quizController = Get.find<QuizController>();
  final OneVOneController oneVOneControllerroller = Get.find<OneVOneController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        switch (profileController.rxRequestStatus.value) {
          case Status.loading:
            return HomeScreenWithShimmer();
          case Status.internetError:
            return GeneralErrorScreen(
                onTap: () => profileController.getUserProfile());
          case Status.error:
            return GeneralErrorScreen(
                onTap: () => profileController.getUserProfile());
          case Status.completed:
            return Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: SvgPicture.asset(
                    AppImages.homeImage,
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    fit: BoxFit.cover,
                  ),
                ),
                // Positioned widget removed to wrap content in a SingleChildScrollView
                Padding(
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    top: 60.h,
                    bottom: 20.h,
                  ),
                  child: Column(
                    children: [
                      CustomHomeAppbar(
                        name: profileController.profileModel.value.fullName ??
                            'Your Name',
                        image: profileController.profileModel.value.image ?? '',
                      ),
                      SizedBox(height: 20.h),

                      ///================== Home Row ====================
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          children: [
                            CustomHomeRow(
                              rank:
                                  "${profileController.profileModel.value.rank ?? 'New'}",
                              xp: "${profileController.profileModel.value.xp ?? '0'}",
                            ),
                            SizedBox(height: 20.h),

                            ///================== Banner ====================
                            profileController.sponserModel.value.image != null &&
                                    profileController
                                        .sponserModel.value.image!.isNotEmpty
                                ?
                            CustomNetworkImage(
                              imageUrl:
                                  profileController.sponserModel.value.image ??
                                      '',
                              height: 180.h,
                              width: MediaQuery.sizeOf(context).width,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                            ) : Container( 
                              height: 180.h,
                              width: MediaQuery.sizeOf(context).width, 
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                              ),
                            ),
                            // : CustomImage(
                            //     // height: 150.h,
                            //     width: MediaQuery.sizeOf(context).width,
                            //     boxFit: BoxFit.cover,
                            //     imageSrc: AppImages.banner3,
                            //   ),
                            SizedBox(height: 20.h),

                            ///============== Play Friend ================
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(AppRoutes.friendScreen);
                              },
                              child: Container(
                                width: MediaQuery.sizeOf(context).width,
                                padding: EdgeInsets.all(15.h),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  border: Border.all(
                                      color: AppColors.primary, width: 2),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 50.h,
                                      width: 50.w,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: CustomImage(
                                          imageSrc: AppIcons.users,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 20.w),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: "Play friend",
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.neutral,
                                        ),
                                        CustomText(
                                          text: "Challenge a friend to 1v1",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.neutral03,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),

                            ///================ Match =================
                            CustomHomeCard(
                              isLoading: quizController.playStartLoading.value,
                              imageSrc: AppIcons.switchicon,
                              name: "Find 1v1 match",
                              title: "Challenge a random player",
                              playButton: () async {
                                // final userId = await SharePrefsHelper.getString(
                                //     AppConstants.userId);
                                // quizController.playFriend(
                                //     friendId: userId, isOneVsOne: true); 

                              if( oneVOneControllerroller.isSocketConnected.value){
                                   Get.to(() => WaitForOpponentScreen(
                                      myFlagUrl: profileController.profileModel
                                              .value.country?.flagUrl ??
                                          '',
                                      myImageUrl: profileController
                                              .profileModel.value.image ??
                                          '',
                                      myName: profileController
                                              .profileModel.value.fullName ??
                                          '',
                                      varsityName: profileController
                                              .profileModel.value.university ??
                                          '',
                                      rank: profileController
                                                  .profileModel.value.rank !=
                                              null
                                          ? profileController
                                              .profileModel.value.rank!
                                              .toString()
                                          : '',
                                    ));
                              }else{  
                                SocketApi.init();
                                showCustomSnackBar(
                                    "Please check your internet connection",);
                              }

                               
                              },
                            ),

                            ///================ Review =================
                            CustomHomeCard(
                              imageSrc: AppIcons.link,
                              name: "Review mode",
                              title: "Review your progress",
                              playButton: () {
                                Get.toNamed(AppRoutes.quizQuestionScreen);
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            );
        }
      }),
      bottomNavigationBar: NavBar(currentIndex: 2),
    );
  }
}
