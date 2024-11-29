import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomStackProfile extends StatelessWidget {
  const CustomStackProfile(
      {super.key, this.imageSrc, this.countryFlag, this.height, this.width});

  final String? imageSrc;
  final String? countryFlag;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ///================== Profile Image ====================
        CustomNetworkImage(
          imageUrl: imageSrc != null && imageSrc!.isNotEmpty
              ? ApiUrl.imageUrl + imageSrc!
              : AppConstants.unkown,
          height: height ?? 70.h,
          width: width ?? 70.w,
          boxShape: BoxShape.circle,
        ),

        ///================== Flag Image ====================
        Positioned(
          bottom: 0,
          right: 0,
          child: CustomNetworkImage(
            imageUrl: countryFlag != null && countryFlag!.isNotEmpty
                ? countryFlag!
                : AppConstants.bdFlag,
            height: 20.h,
            width: 20.w,
          ),
        ),
      ],
    );
  }
}
