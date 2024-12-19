// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_project_quiz_app/utils/app_colors/app_colors.dart';
import 'package:flutter_project_quiz_app/view/components/custom_text/custom_text.dart';
import 'package:flutter_project_quiz_app/view/screens/profile_screen/inner_widget/custom_stack_profile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class  CustomLeaderRow extends StatelessWidget {
  const  CustomLeaderRow({super.key, required this.image, required this.name, required this.xp, required this.rank, required this.countryImage}); 

     
     final String image; 
     final String name; 
     final String xp;   
     final String rank;  
     final String countryImage;



  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        height: 80.h,
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20,),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment:
            CrossAxisAlignment.center,
            children: [
              CustomText(
                text: rank,
                fontSize: 20.w,
                fontWeight: FontWeight.w500,
                color: AppColors.neutral03,
              ),
              SizedBox(width: 20.w,),
              CustomStackProfile(
                imageSrc: image,  
                countryFlag: countryImage,

               ),
              SizedBox(width: 20.w,),
              Expanded(
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      child: CustomText(
                        text: name,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500,
                        color: AppColors.neutral, 
                        overflow: TextOverflow.ellipsis, 
                       // maxLines: 2,
                      ),
                    ),
                    CustomText(
                      text: xp,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w400,
                      color: AppColors.neutral03,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
