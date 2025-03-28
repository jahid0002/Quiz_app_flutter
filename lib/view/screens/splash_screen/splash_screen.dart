// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, sized_box_for_whitespace

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/view/screens/authentication/auth_controller/auth_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../utils/app_images/app_images.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});
  final AuthController authController = Get.find<AuthController>();

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 3), () async {
        final token =
            await SharePrefsHelper.getString(AppConstants.bearerToken);
        final userId = await SharePrefsHelper.getString(AppConstants.userId); 
        final isVarify = await SharePrefsHelper.getBool(AppConstants.isVarify);
        if (token.isNotEmpty && userId.isNotEmpty && isVarify == true) {
          Get.offAllNamed(AppRoutes.homeScreen);
        } else {
          Get.offAllNamed(AppRoutes.onboardingScreenOne);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SvgPicture.asset(
          AppImages.splashScreenImage,
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
