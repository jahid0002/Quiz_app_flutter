// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class CustomHomeAppbar extends StatelessWidget {
  const CustomHomeAppbar({super.key, required this.name, required this.image}); 

  final String name; 
  final String image;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            ///================== Name ====================
            SizedBox( 
              width: 250.w,
              child: CustomText(
                text: name,
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppColors.neutral, 
                maxLines: 3, 
                textAlign: TextAlign.start,
              ),
            ),
            ///================== Title ====================
            CustomText(
              text: AppStrings.letSPlayTheQuiz,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.primary,
            ),
          ],
        ),
        ///================== Profile Image ====================
        GestureDetector(
          onTap: (){
            Get.toNamed(AppRoutes.profileScreen);
          },
          child: CustomNetworkImage(
            imageUrl: image.isEmpty && image == ""? AppConstants.unkown :image,
            height: 56.h,
            width: 56.w,
            boxShape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}
