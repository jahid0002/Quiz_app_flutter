// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/nav_bar/nav_bar.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/inner_widget/custom_home_appbar.dart';
import 'package:flutter_project_quiz_app/view/screens/home_screen/inner_widget/custom_home_row.dart';
import 'package:flutter_project_quiz_app/view/screens/info_screen/info_controller/info_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/info_screen/info_model/info_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class InfoScreen extends StatelessWidget {
   InfoScreen({super.key});
  final InfoController infoController =Get.find<InfoController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
      () {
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
              Positioned(
                top: 80,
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
                        CustomHomeAppbar(),
                        SizedBox(
                          height: 20.h,
                        ),

                        ///================== Home Row ====================
                        CustomHomeRow(),
                        SizedBox(
                          height: 20.h,
                        ),

                        ///================== Banner ====================
                        CustomImage(
                            width: MediaQuery.sizeOf(context).width,
                            boxFit: BoxFit.cover,
                            imageSrc: AppImages.banner3),
                        CustomText(
                          top: 30.h,
                            text: contents[infoController.currentIndex.value].headerName,
                            color: AppColors.neutral,
                            fontSize: 34.sp,
                            fontWeight: FontWeight.w700),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              color: AppColors.neutral,
                              fontSize: 14.sp,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                  text: contents[infoController.currentIndex.value].secondName,
                                  style: TextStyle(
                                      color: AppColors.neutral,
                                      fontSize: 34.sp,
                                      fontWeight: FontWeight.w700)),
                              TextSpan(
                                  text: contents[infoController.currentIndex.value].endName,
                                  style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 34.sp,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                        CustomText(
                            top: 20.h,
                            text: contents[infoController.currentIndex.value].title,
                            color: AppColors.neutral03,
                            fontSize: 16.sp,
                            maxLines: 2,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w500,
                            bottom: 30.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                contents.length,
                                    (index) => buildDot(index, context),
                              ),
                            ),
                            CustomButton(
                              height: 45.h,
                              width: 90.w,
                              onTap: () {
                                if (infoController.currentIndex.value < 4) {
                                  infoController.currentIndex.value =
                                      infoController.currentIndex.value + 1;
                                } else {
                                  //Get.offAllNamed(AppRoutes.splashScreenTwo);
                                }
                              },
                              title: infoController.currentIndex.value >= 4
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


                      ],
                  ),
                ),
              )
            ],
          );
        }
      ),
      bottomNavigationBar: NavBar(currentIndex: 0),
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
