// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInvaitationCard extends StatelessWidget {
  const CustomInvaitationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        height: 80.h,
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 20,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomText(
                text: "1",
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: AppColors.neutral03,
              ),
              SizedBox(
                width: 10.w,
              ),
              Stack(
                children: [
                  ///================== Profile Image ====================
                  CustomNetworkImage(
                    imageUrl: AppConstants.profileImage,
                    height: 50.h,
                    width: 50.w,
                    boxShape: BoxShape.circle,
                  ),

                  ///================== Flag Image ====================
                  Positioned(
                      bottom: 0,
                      right: 0,
                      child: CustomImage(
                          imageSrc: AppIcons.flag1, height: 20.h, width: 20.w)),
                ],
              ),
              SizedBox(
                width: 5.w,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: CustomText(
                      text: "Madelyn Diasdfdfs",
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                      color: AppColors.neutral, 
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  CustomText(
                    text: "950 XP",
                    fontSize: 10.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.neutral03,
                  ),
                ],
              ), 
              Spacer(),
              IconButton(onPressed: (){}, icon: Icon(Icons.check,color: AppColors.green,size: 25.w,),),
              IconButton(onPressed: (){}, icon: Icon(Icons.close,color: AppColors.lightRed,size: 25.w,),)
            ],
          ),
        ),
      ),
    );
  }
}
