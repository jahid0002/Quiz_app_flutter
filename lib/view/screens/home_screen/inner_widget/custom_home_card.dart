// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomHomeCard extends StatelessWidget {
  final String imageSrc;
  final String name;
  final String title;
  final VoidCallback playButton;  
  final bool? isLoading;

  const CustomHomeCard({
    super.key,
    required this.imageSrc,
    required this.name,
    required this.title,
    required this.playButton, this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        width: MediaQuery.sizeOf(context).width,
        padding: EdgeInsets.all(15.h),
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.all(Radius.circular(8)),
            border: Border.all(color: AppColors.primary, width: 2)),
        child: Row(
          children: [
            Container(
              height: 50.h,
              width: 50.w,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: CustomImage(
                  imageSrc: imageSrc,
                ),
              ),
            ),
            SizedBox(
              width: 20.w,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutral,
                ),
                CustomText(
                  text: title,
                  fontSize: 12.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.neutral03,
                ),
                SizedBox(
                  height: 5.h,
                ),
                Row(
                  children: [
                  isLoading!? CustomLoader(): CustomButton(
                      height: 45.w,
                      width: 80.w,
                      fontSize: 16.w,
                      marginHorizontal: 0,
                      marginVertical: 0,
                      onTap: () {
                        playButton();
                      },
                      title: "Play",
                    ),
                    SizedBox(
                      width: 20.w,
                    ),
                    CustomButton(
                      height: 45.w,
                      width: 80.w,
                      fontSize: 16.w,
                      marginHorizontal: 0,
                      marginVertical: 0,
                      onTap: () {
                        Get.toNamed(AppRoutes.infoScreen);
                      },
                      title: "Info",
                    )
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
