// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInvaitationCard extends StatelessWidget {
  const CustomInvaitationCard({
    super.key,
    required this.possition,
    required this.name,
    required this.score,
    required this.image,
    required this.flag,
    this.acceptInvaitationButton,
    this.rejectInvaitationButton,
  });

  final String possition;
  final String name;
  final String score;
  final String image;
  final String flag;
  final VoidCallback? acceptInvaitationButton;
  final VoidCallback? rejectInvaitationButton;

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
              ///================== Possition ====================
              CustomText(
                text: possition,
                fontSize: 10.w,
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
                    imageUrl: image,
                    height: 50.h,
                    width: 50.w,
                    boxShape: BoxShape.circle,
                  ),

                  ///================== Flag Image ====================
                  Positioned(
                      bottom: 0,
                      right: 0,
                      child: CustomNetworkImage(
                          imageUrl: flag, height: 15.h, width: 15.w)),
                ],
              ),
              SizedBox(
                width: 5.w,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [ 
                  ///================== Name ====================
                  Flexible(
                    child: CustomTextName(
                      text: name,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                      color: AppColors.neutral,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ), 
                  //
                  CustomText(
                    text:"Rank: $score",
                    fontSize: 10.w,
                    fontWeight: FontWeight.w600,
                    color: AppColors.neutral03,
                  ),
                ],
              ),
              Spacer(),
              IconButton(
                onPressed: acceptInvaitationButton,
                icon: Icon(
                  Icons.check,
                  color: AppColors.green,
                  size: 25.w,
                ),
              ),
              IconButton(
                onPressed: rejectInvaitationButton,
                icon: Icon(
                  Icons.close,
                  color: AppColors.lightRed,
                  size: 25.w,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
