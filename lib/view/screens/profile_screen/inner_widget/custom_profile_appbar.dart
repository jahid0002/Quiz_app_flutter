// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
class CustomProfileAppbar extends StatelessWidget implements PreferredSizeWidget  {
  final IconData? icon;
  final String name;
  final void Function()? onTap;
  const CustomProfileAppbar({super.key, this.icon,required this.name, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: (){
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back,
            color: AppColors.white,
          ),
        ),
        CustomText(
          text: name,
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
        IconButton(
            onPressed: () {
              //Get.toNamed(AppRoutes.settingsScreen);
            },
            icon: Icon(
              icon,
              color: AppColors.white,
            ))
      ],
    );
  }
  @override
  // TO DO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(80);
}
