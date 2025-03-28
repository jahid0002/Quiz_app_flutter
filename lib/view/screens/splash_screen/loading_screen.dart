import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_slider/custom_slider.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'dart:async';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  double currentValue = 10;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    startLoading();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void startLoading() {
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (currentValue >= 300) {
        _timer.cancel();
        Get.offAllNamed(AppRoutes.homeScreen);
      } else {
        setState(() {
          currentValue += 1;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      backgroundColor: AppColors.primary,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: LoadingAnimationWidget.flickr(
              leftDotColor: AppColors.white,
              rightDotColor: AppColors.black,
              size: 200.w,
            ),
          ),
          // CustomSlider(
          //   height: 30.h,
          //   currentWidth: 300.w,
          //   currentValue: currentValue.w,
          //   color: AppColors.black,
          // ),
          CustomSlider(
            min: 0,
            max: 300.w,
            currentValue: currentValue.w,
            height: 15.h,
            currentWidth: 300.w,
            color: AppColors.red,
          ),

          CustomText(
            text: 'Loading...',
            fontSize: 30.w,
            fontWeight: FontWeight.w500,
            color: AppColors.red,
          ),
        ],
      ),
    );
  }
}
