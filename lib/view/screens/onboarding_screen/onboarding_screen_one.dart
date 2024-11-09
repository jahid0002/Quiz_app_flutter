
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
   // final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: GestureDetector(
        onTap: (){
          Get.toNamed(AppRoutes.onboardingScreenTwo);
        },
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: SvgPicture.asset(
            AppImages.onboarding1,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
