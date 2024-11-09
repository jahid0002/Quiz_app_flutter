// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomProfileAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String appBarContent;
  final IconData? icon;
  final void Function()? onTap;
  final void Function()? iconOnTap;

  const CustomProfileAppbar({
    super.key,
    required this.appBarContent,
    this.onTap, this.icon, this.iconOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
        toolbarHeight: 80,
        elevation: 0,
        foregroundColor: Colors.transparent,
        centerTitle: true,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
            onPressed: onTap ??
                    () {
                  Navigator.pop(context);
                },
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.white,
              size: 20,
            )),
        actions: [
          IconButton(
            onPressed: iconOnTap,
            icon: Icon(
              icon,
              color: AppColors.white,
            ),
          ),
          SizedBox(width: 10,),
        ],
        title: CustomText(
          text: appBarContent,
          fontSize: 20.w,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        ));
  }

  @override
  // TO DO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(60);
}
