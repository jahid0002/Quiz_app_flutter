import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfScreen extends StatelessWidget {
  const PdfScreen({super.key, required this.pdfUrl, required this.title});

  final String pdfUrl;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(
              Icons.arrow_back_ios,
              size: 22.w,
            ),
          ),
          title: Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20.w,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
          backgroundColor: AppColors.primary),
      body: Container(
        color: AppColors.primary,
        child: SfPdfViewer.network(
          pdfUrl,
          canShowPaginationDialog: true,
          canShowScrollHead: true,
          currentSearchTextHighlightColor: AppColors.primary,
          otherSearchTextHighlightColor: AppColors.primary,
        ),
      ),
    );
  }
}
