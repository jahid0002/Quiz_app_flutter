
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
class HomeScreenWithShimmer extends StatelessWidget {
  const HomeScreenWithShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Container(color: Colors.blue[50]), // Your background color
          ),
          SingleChildScrollView(
            child: Padding(
              padding:  EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                top: 60.h,
                bottom: 20.h,
              ),
              child: Column(
                children: [
                  _buildShimmerAppBar(),
                  SizedBox(height: 20.h),
                  _buildShimmerStats(),
                  SizedBox(height: 20.h),
                  _buildShimmerBanner(),
                  SizedBox(height: 20.h),
                  _buildShimmerButton(),
                  SizedBox(height: 10.h),
                  _buildShimmerButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerAppBar() {
    return Shimmer.fromColors(
      baseColor: Colors.blue[100]!, // Slightly darker than the background
      highlightColor: Colors.white, // Bright shimmer effect
      child: Row(
        children: [
          
         // SizedBox(width: 20.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 20.h,
                width: 150.w,
                color: Colors.grey[300],
              ),
              SizedBox(height: 10.h),
              Container(
                height: 15.h,
                width: 100.w,
                color: Colors.grey[300],
              ),
            ],
          ),  
          const Spacer(),
          CircleAvatar(radius: 30.r, backgroundColor: Colors.grey[300]),
        ],
      ),
    );
  }

  Widget _buildShimmerStats() {
    return Shimmer.fromColors(
      baseColor: Colors.blue[100]!, // Slightly darker blue
      highlightColor: Colors.white, // Contrast highlight
      child: Container(
        height: 80.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
    );
  }

  Widget _buildShimmerBanner() {
    return Shimmer.fromColors(
      baseColor: Colors.blue[100]!, // Base shimmer color
      highlightColor: Colors.white, // Highlight shimmer color
      child: Container(
        height: 180.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
    );
  }

  Widget _buildShimmerButton() {
    return Shimmer.fromColors(
      baseColor: Colors.blue[100]!, // Base shimmer
      highlightColor: Colors.white, // Highlight shimmer
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(15.h),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Container(
              height: 50.h,
              width: 50.w,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            SizedBox(width: 20.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 20.h,
                  width: 150.w,
                  color: Colors.grey[300],
                ),
                SizedBox(height: 10.h),
                Container(
                  height: 15.h,
                  width: 100.w,
                  color: Colors.grey[300],
                ), 
                 SizedBox(height: 10.h),
                Container(
                  height: 15.h,
                  width: 100.w,
                  color: Colors.grey[300],
                ), SizedBox(height: 10.h),
                Container(
                  height: 15.h,
                  width: 100.w,
                  color: Colors.grey[300],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}