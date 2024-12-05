import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/service/api_url.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';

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
        title:  Text(title),
  backgroundColor: AppColors.primary
      ),
      body: Container( 
        color: AppColors.primary,
        child: SfPdfViewer.network( 
        "${ApiUrl.imageUrl}$pdfUrl",  
          canShowPaginationDialog: true,
          canShowScrollHead: true, 
          currentSearchTextHighlightColor:  AppColors.primary, 
          otherSearchTextHighlightColor: AppColors.primary,
        ),
      ),
    );
  }
}
