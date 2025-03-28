// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/utils/app_const/app_const.dart';
import 'package:flutter_project_quiz_app/utils/app_strings/app_strings.dart';
import 'package:flutter_project_quiz_app/view/components/custom_loader/custom_loader.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/components/nav_bar/nav_bar.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/book_categorise_controller/book_categorise_controller.dart';
import 'package:flutter_project_quiz_app/view/screens/book_categorise_screen/inner_widget/custom_book_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BookCategoriseScreen extends StatelessWidget {
   BookCategoriseScreen({super.key}); 

  final BookCategoriseController bookCategoriseController = Get.find<BookCategoriseController>(); 
   
     // Calculate the childAspectRatio dynamically
 

  @override
  Widget build(BuildContext context) { 
       double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double childAspectRatio = screenWidth / (screenHeight / 1.4);
    return Scaffold(
      backgroundColor: AppColors.primary, 
      appBar: AppBar( 
        title: CustomText(text: AppStrings.categories,fontSize: 20.w,fontWeight: FontWeight.w600, color: AppColors.white,), 
        centerTitle: true, 
        backgroundColor: AppColors.primary,),
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10, top: 30),
        child: Column(
          children: [
            Expanded(
              child: Container(
                height: MediaQuery.sizeOf(context).height,
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Color(0xFF49acf3), AppColors.white],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30))),
                child: Padding(
                  padding: EdgeInsets.only(left: 10, right: 10, top: 20.h),
                  //========================= Grid View =========================
                  child: Obx(
                   () {  
                         
                    switch(bookCategoriseController.status.value){
                      case Status.loading : return CustomLoader(); 
                      case Status.internetError : return CustomLoader(); 
                      case Status.error : return CustomLoader(); 
                      case Status.completed :  return GridView(
                        // physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: childAspectRatio,
                          mainAxisSpacing: 20.h,
                          crossAxisSpacing: 20.w,
                          crossAxisCount: 2,
                        ),
                        children: List.generate(bookCategoriseController.cetagoriesModelList.length, (index) { 
                          final data = bookCategoriseController.cetagoriesModelList[index];
                          return CustomBookContainer(
                            imageSrc: data.image??'',
                            title: data.name??'',
                            onTap: () { 
                              bookCategoriseController.showPopup(model: data);
                            },
                          );
                        }),
                      ); 
                    }




                     
                    }
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavBar(currentIndex: 0),
    );
  }
}
