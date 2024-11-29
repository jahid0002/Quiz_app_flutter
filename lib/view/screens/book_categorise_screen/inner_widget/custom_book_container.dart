// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBookContainer extends StatelessWidget {
  const CustomBookContainer(
      {super.key,
      required this.imageSrc,
      required this.title,
      required this.onTap});

  final String imageSrc;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width / 2.8,
      decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.all(Radius.circular(10))),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CustomNetworkImage(
              imageUrl: ApiUrl.imageUrl+imageSrc,
              height: 170.h,
              width: 200.w,
            ),
            SizedBox(
              height: 10.h,
            ),
            CustomButton(
              onTap: () {
                onTap();
              },
              height: 44.h,
              title: title, 
              fontSize: 12.w,
            ),
          ],
        ),
      ),
    );
  }
}
