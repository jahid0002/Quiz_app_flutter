// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_images/app_images.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_image/custom_image.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/book_categorise_controller/book_categorise_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class CustomBookContainer extends StatelessWidget {
   CustomBookContainer({super.key});
  final BookCategoriseController bookCategoriseController = Get.find<BookCategoriseController>();

  @override
  Widget build(BuildContext context) {
    return Container(
     // padding: EdgeInsets.all(10),
      //height: 280.h,
      width: MediaQuery.sizeOf(context).width / 2.4,
      decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.all(Radius.circular(10))),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CustomImage(imageSrc: AppImages.book1),
            SizedBox(
              height: 10.h,
            ),
            CustomButton(
              onTap: () {
                bookCategoriseController.showPopup();
              },
              height: 44.h,
              title: AppStrings.ent,
            ),
          ],
        ),
      ),
    );
  }
}
