import 'dart:async';
import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/core/app_routes/app_routes.dart';
import 'package:flutter_project_quiz_app/core/dependency/dependency_injection.dart';
import 'package:flutter_project_quiz_app/firebase_options.dart';
import 'package:flutter_project_quiz_app/helper/shared_prefe/shared_prefe.dart';
import 'package:flutter_project_quiz_app/service/api_client.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/service/socket_service.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'view/components/device_utils/device_utils.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  DeviceUtils.lockDevicePortrait();
  DependencyInjection di = DependencyInjection();
  di.dependencies();

  SocketApi.init();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.detached) {
      // App is being terminated
      handleAppClose();
    }
  }

  Future<void> handleAppClose() async {
    try {
      // Perform necessary cleanup or API call
      await confirmUserOffline();
      // Close socket connection
    } catch (e) {
      debugPrint("Error during app close handling: $e");
    }
  }

  Future<void> confirmUserOffline() async {
    final userId = await SharePrefsHelper.getString(AppConstants.userId);

    if (userId.isEmpty) return;
    try {
      // Example API call to mark user offline
      // Use your actual API service

      var body = {"isActive": false};

      var response = await ApiClient.patchData(
          ApiUrl.exitUser(userId: userId), jsonEncode(body));

      if (response.statusCode == 200) {
        debugPrint("User offline confirmed successfully");
      }
    } catch (e) {
      debugPrint("Failed to confirm user offline: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: const Size(375, 812),
      child: GetMaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.white,
          appBarTheme: const AppBarTheme(
            toolbarHeight: 65,
            elevation: 0,
            centerTitle: true,
            backgroundColor: AppColors.white,
            iconTheme: IconThemeData(color: AppColors.white),
          ),
        ),
        debugShowCheckedModeBanner: false,
        defaultTransition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 200),
        initialRoute: AppRoutes.splashScreen,
        navigatorKey: Get.key,
        getPages: AppRoutes.routes,
      ),
    );
  }
}
