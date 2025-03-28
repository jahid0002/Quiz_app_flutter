// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_check.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/general_error.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/inner_widget/custom_recent_profile.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/inner_widget/custrom_profile_score.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_controller/profile_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_model/resend_match_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {  



  
    RxList<ResaendMatchModel> resendMatchList = <ResaendMatchModel>[].obs;

  getResendMatch() async {
    final id = await SharePrefsHelper.getString(AppConstants.userId);

    var response = await ApiClient.getData(ApiUrl.resendMatch(userId: id));

    if (response.statusCode == 200) {
     // showCustomSnackBar(response.body['message'], isError: false);

      resendMatchList.value = List<ResaendMatchModel>.from(response.body["data"]
              ["matches"]
          .map((x) => ResaendMatchModel.fromJson(x)));
    }else if(response.statusCode == 400){
     // rxRequestStatus.value = Status.completed; 
      resendMatchList.value = []; 
      return;
    } else {
      ApiChecker.checkApi(response);
    }
  }
  final ProfileController profileController = Get.find<ProfileController>();

  final ScrollController scrollController = ScrollController();   

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getResendMatch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.primary,
      body: Obx(
        () {
          switch (profileController.rxRequestStatus.value) {
            case Status.loading:
              return Center(child: CustomLoader());
            case Status.internetError:
              return Center(child: CustomLoader());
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
                      AppImages.quizImage,
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height,
                      fit: BoxFit.cover,
                    ),
                  ),

                  ///================== Profile Appbar ====================
                  // CustomProfileAppbar(
                  //   appBarContent: "Profile",
                  //   icon: Icons.settings,
                  //   iconOnTap: () {
                  //     Get.toNamed(AppRoutes.settingsScreen);
                  //   },
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 40,
                      left: 10,
                      right: 10,
                    ),
                    child: Column(
                      children: [
                        //========= App Bar ===========//
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                                onTap: () {
                                  Get.toNamed(AppRoutes.homeScreen);
                                },
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  size: 22,
                                  color: AppColors.white,
                                )),
                            CustomText(
                              text: AppStrings.profile,
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                            ),
                            IconButton(
                              onPressed: () {
                                Get.toNamed(AppRoutes.settingsScreen);
                              },
                              icon: Icon(
                                Icons.settings,
                                color: AppColors.white,
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 80),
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
                                      AppColors.primary,
                                      AppColors.white
                                    ],
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 70.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center, 
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox( 
                                          width: 300.w,
                                          child: CustomText(
                                            text: profileController.profileModel
                                                    .value.fullName ??
                                                "",
                                            fontSize: 24,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.neutral,  
                                            maxLines: 3,
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        CustomNetworkImage(
                                            imageUrl: profileController
                                                            .profileModel
                                                            .value
                                                            .country!
                                                            .flagUrl !=
                                                        null &&
                                                    profileController
                                                        .profileModel
                                                        .value
                                                        .country!
                                                        .flagUrl!
                                                        .isNotEmpty
                                                ? profileController.profileModel
                                                    .value.country!.flagUrl!
                                                : AppConstants.bdFlag,
                                            height: 25,
                                            width: 35)
                                      ],
                                    ),
                                    SizedBox(height: 20.h),
                                    CustromProfileScore(
                                        xp: "${profileController.profileModel.value.xp ?? 0}"),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width,
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(30)),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 20.0.w,
                                                vertical: 20.w),

                                            //========================= Recent Matches =========================//

                                            child: ListView(
                                              padding: EdgeInsets.zero,
                                              shrinkWrap: true,
                                              physics: BouncingScrollPhysics(),
                                              children: List.generate(
                                            
                                                      resendMatchList
                                                      .length, (index) {
                                                final item = 
                                                    resendMatchList[index];
                                                return CustomRecentProfile(
                                                  myImageSrc: profileController
                                                          .profileModel
                                                          .value
                                                          .image ??
                                                      "",
                                                  myCountryImageSrc:
                                                      profileController
                                                              .profileModel
                                                              .value
                                                              .country
                                                              ?.flagUrl ??
                                                          "",
                                                  oppoentImageSrc:
                                                      item.opponentId?.image ??
                                                          "",
                                                  oppoentCountryImageSrc: item
                                                          .opponentId
                                                          ?.country
                                                          ?.flagUrl ??
                                                      "",
                                                  xp: item.result == "win"
                                                      ? "+ ${item.xp ?? "0"} XP"
                                                      : "- ${item.xp ?? "0"} XP",
                                                  xpColor: item.result == "win"
                                                      ? AppColors.lightGreen
                                                      : AppColors.red,
                                                );
                                              }),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              //============= Profile Image =============//
                              Positioned(
                                top: -60.h,
                                // right: 0,
                                left: MediaQuery.sizeOf(context).width / 3.2,
                                child: profileController
                                                .profileModel.value.image !=
                                            null &&
                                        profileController.profileModel.value
                                            .image!.isNotEmpty
                                    ? CustomNetworkImage(
                                        imageUrl:
                                            profileController.profileModel.value.image ?? "",
                                        height: 120.h,
                                        width: 120.w,
                                        boxShape: BoxShape.circle,
                                      )
                                    : CustomNetworkImage(
                                        imageUrl: AppConstants.unkown,
                                        height: 120.h,
                                        width: 120.w,
                                        boxShape: BoxShape.circle,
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
          }
        },
      ),
      //  bottomNavigationBar: NavBar(currentIndex: 3),
    );
  }
}
