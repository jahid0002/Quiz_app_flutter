import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_icons/app_icons.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomStackProfile extends StatelessWidget {
  const CustomStackProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        ///================== Profile Image ====================
        CustomNetworkImage(
          imageUrl: AppConstants.profileImage,
          height: 70.h,
          width: 70.w,
          boxShape: BoxShape.circle,
        ),
        ///================== Flag Image ====================
        Positioned(
            bottom: 0,
            right: 0,
            child: CustomImage(
                imageSrc: AppIcons.flag1,
                height: 20.h,
                width: 20.w)),


      ],
    );
  }
}
