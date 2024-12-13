// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_button/custom_button.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/cetagories_model/cetagories_model.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/inner_widget/pdf_screen/pdf_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BookCategorisePopup extends StatelessWidget {
  const BookCategorisePopup({super.key, required this.cetagoriesModel});

  final CetagoriesModel cetagoriesModel;

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          cetagoriesModel.conditions != null &&
                  cetagoriesModel.conditions!.isNotEmpty
              ? Column(
                  children: List.generate(cetagoriesModel.conditions!.length,
                      (index) {
                    return Column(
                      children: [
                        CustomButton(
                          onTap: () {
                            Navigator.pop(context);
                            Get.to(() => PdfScreen(
                                  pdfUrl:
                                      cetagoriesModel.conditions?[index].pdf ??
                                          "",
                                  title:
                                      cetagoriesModel.conditions?[index].name ??
                                          "",
                                ));
                          },
                          borderRadius: 4,
                          isBorder: true,
                          title: cetagoriesModel.conditions?[index].name ?? "",
                          fillColor: AppColors.primary,
                          textColor: AppColors.white,
                          fontSize: 12.w,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                      ],
                    );
                  }),
                )
              : CustomText(
                  text: "Conditions not found",
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
        ]

        //==================== Condition 1 ====================
        // CustomButton(
        //   onTap: () {
        //     Navigator.pop(context);
        //     Get.to(() => PdfScreen(
        //           pdfUrl: cetagoriesModel.condition1?.pdf ?? "",
        //           title: cetagoriesModel.condition1?.name ?? "",
        //         ));
        //   },
        //   borderRadius: 4,
        //   isBorder: true,
        //   title: cetagoriesModel.condition1?.name ?? "",
        //   fillColor: AppColors.primary,
        //   textColor: AppColors.white,
        //   fontSize: 12.w,
        // ),
        // SizedBox(
        //   height: 10.h,
        // ),
        // //============================ Condition 2 ===========================
        // CustomButton(
        //   onTap: () {
        //     Navigator.pop(context);
        //     Get.to(() => PdfScreen(
        //           pdfUrl: cetagoriesModel.condition2?.pdf ?? "",
        //           title: cetagoriesModel.condition2?.name ?? "",
        //         ));
        //   },
        //   borderRadius: 4,
        //   isBorder: true,
        //   title: cetagoriesModel.condition2?.name ?? "",
        //   fillColor: AppColors.primary,
        //   textColor: AppColors.white,
        //   fontSize: 12.w,
        // ),
        // SizedBox(
        //   height: 10.h,
        // ),
        // //====================== Condition 3 ===========================
        // CustomButton(
        //   onTap: () {
        //     Navigator.pop(context);
        //     Get.to(() => PdfScreen(
        //           pdfUrl: cetagoriesModel.condition3?.pdf ?? "",
        //           title: cetagoriesModel.condition3?.name ?? "",
        //         ));
        //   },
        //   borderRadius: 4,
        //   isBorder: true,
        //   title: cetagoriesModel.condition3?.name ?? "",
        //   fillColor: AppColors.primary,
        //   textColor: AppColors.white,
        //   fontSize: 12.w,
        // )

        );
  }
}
