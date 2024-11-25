// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import '../../../utils/app_colors/app_colors.dart';

// class CustomSlider extends StatefulWidget {
//   const CustomSlider(
//       {super.key,
//       this.min,
//       this.max,
//       this.currentValue,
//       this.height,
//       this.currentWidth, this.color});

//   final double? min;
//   final double? max;
//   final double? currentValue;
//   final double? height;
//   final double? currentWidth;
//   final Color? color;

//   @override
//   State<CustomSlider> createState() => _CustomSliderState();
// }

// class _CustomSliderState extends State<CustomSlider> {
//   double width = 0;

//   @override
//   Widget build(BuildContext context) {
//     createMethod();
//     return Stack(
//       children: [
//         Container(
//           width: widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3,
//           height: widget.height ?? 7.w,
//           decoration: BoxDecoration(
//             color: AppColors.white,
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//         Container(
//           height: widget.height ?? 7.w,
//           width: width,
//           decoration: BoxDecoration(
//             color: widget.currentValue == null || widget.currentValue == 0
//                 ? AppColors.white
//                 : widget.color?? AppColors.red,
//             borderRadius: const BorderRadius.only(
//                 bottomLeft: Radius.circular(10), topLeft: Radius.circular(10)),
//           ),
//         ),
//       ],
//     );
//   }

//   void createMethod() {
//     if (widget.max != null &&
//         widget.min != null &&
//         widget.currentValue != null) {
//       double minMax = widget.max! - widget.min!;

//       double percent = minMax / widget.currentValue!;

//       double mediaHight =
//           widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3;

//       width = mediaHight / percent;

//       setState(() {});
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/app_colors/app_colors.dart';

class CustomSlider extends StatefulWidget {
  const CustomSlider(
      {super.key,
      this.min,
      this.max,
      this.currentValue,
      this.height,
      this.currentWidth,
      this.color});

  final double? min;
  final double? max;
  final double? currentValue;
  final double? height;
  final double? currentWidth;
  final Color? color;

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _widthAnimation;
  double width = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2), // Duration for smooth transition
      vsync: this,
    );
    _controller.addListener(() {
      setState(() {
        // Update the width value based on animation progress
        width = _widthAnimation.value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    createMethod();

    return Stack(
      children: [
        // Background slider container
        Container(
          width: widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3,
          height: widget.height ?? 7.w,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        // Slider fill (animated width increase/decrease)
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              height: widget.height ?? 7.w,
              width: width,
              decoration: BoxDecoration(
                color: widget.currentValue == null || widget.currentValue == 0
                    ? AppColors.white
                    : widget.color ?? AppColors.red,
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                    bottomRight: Radius.circular(10)),
              ),
            );
          },
        ),
      ],
    );
  }

  // Method to calculate width based on currentValue and animate it smoothly
  void createMethod() {
    if (widget.max != null &&
        widget.min != null &&
        widget.currentValue != null) {
      double minMax = widget.max! - widget.min!;
      double percent = (widget.currentValue! - widget.min!) / minMax;

      double mediaWidth =
          widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3;

      double targetWidth = mediaWidth * percent;

      // Create a Tween to smoothly interpolate between current width and target width
      _widthAnimation = Tween<double>(begin: width, end: targetWidth).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut, // Smooth easing for width change
        ),
      );

      if (!_controller.isAnimating) {
        _controller.forward(
            from: 0); // Start the animation if not already running
      }
    }
  }

  @override
  void dispose() {
    _controller
        .dispose(); // Dispose of the animation controller to avoid memory leaks
    super.dispose();
  }
}
