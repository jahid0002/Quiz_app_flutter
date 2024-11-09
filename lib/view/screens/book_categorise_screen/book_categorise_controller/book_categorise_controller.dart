// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/book_categorise_controller/book_categorise_popup.dart';
import 'package:get/get.dart';
class BookCategoriseController extends GetxController {
  RxBool firstValue = false.obs;

  ///============ Show Family Dailog PopUp===============================
  showPopup() {
    return showDialog(
        context: Get.context!,
        builder: (_) => AlertDialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
          content: BookCategorisePopup(

          ),
        ));
  }
}