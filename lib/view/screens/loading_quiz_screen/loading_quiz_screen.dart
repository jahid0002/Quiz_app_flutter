// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/view/components/custom_slider/custom_slider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
class LoadingQuizScreen extends StatelessWidget {
  const LoadingQuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GestureDetector(
            onTap: (){
              Get.toNamed(AppRoutes.partnerScreen);
            },
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: SvgPicture.asset(
                AppImages.loadingquizimage,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 150,
            child: Center(
              child: CustomSlider(
                height: 28,
                currentWidth: 250,
                currentValue: 50,
                min: 0,
                max: 100,
              ),
            ),
          ),


        ],
      ),
    );
  }
}
