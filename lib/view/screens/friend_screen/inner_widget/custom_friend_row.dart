// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomFriendRow extends StatelessWidget {
  const CustomFriendRow({
    super.key,
    this.position,
    this.imageUrl,
    this.name,
    this.xp,
    this.countryFlag,
    this.playButtonOnTap,
    this.isPlayFriend = true,
    this.loadingAddFriend = false,
  });

  final String? position;
  final String? imageUrl;
  final String? name;
  final String? xp;
  final String? countryFlag;
  final VoidCallback? playButtonOnTap;
  final bool? isPlayFriend;
  final bool? loadingAddFriend;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 10,
        right: 10,
        left: 10,
      ),
      child: Container(
        padding: EdgeInsets.all(10),
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 2, right: 2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  CustomText(
                    text: position ?? "1",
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
                        imageUrl: imageUrl ?? AppConstants.unkown,
                        height: 70.h,
                        width: 70.w,
                        boxShape: BoxShape.circle,
                      ),

                      ///================== Flag Image ====================
                      Positioned(
                          bottom: 0,
                          right: 0,
                          child: CustomNetworkImage(
                              imageUrl: countryFlag ?? AppConstants.bdFlag,
                              height: 20.h,
                              width: 20.w)),
                    ],
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox( 
                        width: 120.w,
                        child: CustomText(
                          text: name ?? "Madelyn Dias",
                          fontSize: 14.w,
                          fontWeight: FontWeight.w500,
                          color: AppColors.neutral, 
                          overflow: TextOverflow.ellipsis,   
                          textAlign: TextAlign.start,
                          
                        ),
                      ),
                      CustomText(
                        text: xp ?? "50 XP",
                        fontSize: 12.w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.neutral03,
                      ),
                    ],
                  ),
                ],
              ),
              isPlayFriend!
                  ? CustomButton(
                      onTap: playButtonOnTap ?? () {},
                      title: AppStrings.play,
                      height: 40.h,
                      width: 80.w,
                      fontSize: 14.w,
                    )
                  : loadingAddFriend!? CustomLoader(): CustomButton(
                      onTap: playButtonOnTap ?? () {},
                      title: AppStrings.add,
                      height: 40.h,
                      width: 80.w,
                      fontSize: 14.w,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
