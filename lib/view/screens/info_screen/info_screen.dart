// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/general_error.dart';
import 'package:flutter_project_quiz_app/view/screens/info_screen/info_controller/info_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/profile_controller/profile_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class InfoScreen extends StatelessWidget {
  InfoScreen({super.key});
  final InfoController infoController = Get.find<InfoController>();
  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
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
        Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomAppBar(
                    appBarContent: "Info",

                    // onTap: () {},
                  ),

                  SizedBox(
                    height: 20.h,
                  ),

                  ///================== Banner ====================
                  Obx(() {
                    switch (infoController.rxRequestStatus.value) {
                      case Status.loading: 
                        return Center(
                          child: Center(child: CustomLoader()),
                        );
                      case Status.internetError:
                        return GeneralErrorScreen(
                            onTap: () => infoController.getInfoRetrieve());
                      case Status.error:
                        return GeneralErrorScreen(
                            onTap: () => infoController.getInfoRetrieve());
                      case Status.completed:
                        return ListView( 
                          shrinkWrap: true, 
                          physics: BouncingScrollPhysics(),
                          children: [
                            profileController.sponserModel.value.image != null
                                ? CustomNetworkImage(
                                    imageUrl: "${ApiUrl.imageUrl}${profileController.sponserModel.value.image ??
                                    ''}",
                                    height: 180.h,
                                    width: MediaQuery.sizeOf(context).width,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                  )
                                : CustomImage(
                                    // height: 150.h,
                                    width: MediaQuery.sizeOf(context).width,
                                    boxFit: BoxFit.cover,
                                    imageSrc: AppImages.banner3,
                                  ),
                            SizedBox(
                              height: 140.h,
                            ),
                            infoController.infoModel.isNotEmpty
                                ? Align( 
                                    alignment: Alignment.centerLeft,
                                  child: CustomText(
                                      top: 30.h,
                                      text: infoController
                                              .infoModel[infoController
                                                  .currentIndex.value]
                                              .title ??
                                          "",
                                      color: AppColors.neutral,
                                      fontSize: 34.sp,
                                      fontWeight: FontWeight.w700,
                                      bottom: 10,
                                    ),
                                )
                                : SizedBox(),
                            infoController.infoModel.isNotEmpty
                                ? Align( 
                                    alignment: Alignment.centerLeft,
                                  child: CustomText(
                                      top: 20.h,
                                      text: infoController
                                              .infoModel[infoController
                                                  .currentIndex.value]
                                              .subTitle ??
                                          "",
                                      color: AppColors.neutral03,
                                      fontSize: 16.sp,
                                      maxLines: 100,
                                      textAlign: TextAlign.start,
                                      fontWeight: FontWeight.w500,
                                      bottom: 30.h,
                                    ),
                                )
                                : SizedBox(),
                            // Spacer(),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.1,
                            ),
                            infoController.infoModel.isNotEmpty
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: List.generate(
                                          infoController.infoModel.length,
                                          (index) => buildDot(index, context),
                                        ),
                                      ),
                                      CustomButton(
                                        height: 45.h,
                                        width: 90.w,
                                        onTap: () {
                                          if (infoController
                                                  .currentIndex.value <
                                              infoController.infoModel.length -
                                                  1) {
                                            infoController.currentIndex.value =
                                                infoController
                                                        .currentIndex.value +
                                                    1;
                                          } else {
                                            // Get.offAllNamed(AppRoutes.homeScreen);
                                            Get.back();
                                          }
                                        },
                                        title:
                                            infoController.currentIndex.value >=
                                                    infoController
                                                            .infoModel.length -
                                                        1
                                                ? 'Back'
                                                : AppStrings.next,
                                        fillColor: AppColors.primary,
                                        isBorder: true,
                                        borderWidth: 1,
                                        textColor: AppColors.white,
                                        borderRadius: 5,
                                        fontSize: 16,
                                      ),
                                    ],
                                  )
                                : SizedBox(),
                          ],
                        );
                    }
                  }),
                ],
              ),
            ))
      ],
    )

        // bottomNavigationBar: NavBar(currentIndex: 0),
        );
  }

  Container buildDot(int index, BuildContext context) {
    return Container(
      height: 12,
      width: infoController.currentIndex.value == index ? 30 : 12,
      margin: EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: infoController.currentIndex.value == index
            ? AppColors.primary
            : AppColors.primary.withOpacity(.5),
      ),
    );
  }
}
