import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/app_colors/app_colors.dart';

class CustomSlider extends StatefulWidget {
  const CustomSlider({
    super.key,
    this.min,
    this.max,
    this.currentValue,
    this.height,
    this.currentWidth,
    this.color,
  });

  final double? min;
  final double? max;
  final double? currentValue;
  final double? height;
  final double? currentWidth;
  final Color? color;

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _widthAnimation;
  double width = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000), // Shorter duration for smoother transitions
      vsync: this,
    );

    _controller.addListener(() {
      setState(() {
        width = _widthAnimation.value;
      });
    });

    _startContinuousUpdate();
  }

  @override
  Widget build(BuildContext context) {
    _createAnimation();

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
        // Slider fill (animated width decrease)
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
                borderRadius: BorderRadius.circular(10),
              ),
            );
          },
        ),
      ],
    );
  }

  // Method to calculate width based on currentValue and animate it smoothly
  void _createAnimation() {
    if (widget.max != null && widget.min != null && widget.currentValue != null) {
      double minMax = widget.max! - widget.min!;
      double percent = (widget.currentValue! - widget.min!) / minMax;

      double mediaWidth = widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3;
      double targetWidth = mediaWidth * percent;

      _widthAnimation = Tween<double>(begin: width, end: targetWidth).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut, // Smoother curve for transitions
        ),
      );

      if (!_controller.isAnimating) {
        _controller.forward(from: 0);
      }
    }
  }

  // Start a timer that updates the animation every 10 milliseconds
  void _startContinuousUpdate() {
    _timer = Timer.periodic(const Duration(milliseconds: 1), (timer) {
      setState(() {
        _createAnimation();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose(); // Dispose of the animation controller to avoid memory leaks
    super.dispose();
  }
}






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
//       this.currentWidth,
//       this.color});

//   final double? min;
//   final double? max;
//   final double? currentValue;
//   final double? height;
//   final double? currentWidth;
//   final Color? color;

//   @override
//   State<CustomSlider> createState() => _CustomSliderState();
// }

// class _CustomSliderState extends State<CustomSlider> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _widthAnimation;
//   double width = 0;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(seconds: 3), // Slower for a smoother feel
//       vsync: this,
//     );
//     _controller.addListener(() {
//       setState(() {
//         // Update the width value based on animation progress
//         width = _widthAnimation.value;
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     createMethod();

//     return Stack(
//       children: [
//         // Background slider container
//         Container(
//           width: widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3,
//           height: widget.height ?? 7.w,
//           decoration: BoxDecoration(
//             color: AppColors.white,
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//         // Slider fill (animated width increase/decrease)
//         AnimatedBuilder(
//           animation: _controller,
//           builder: (context, child) {
//             return Container(
//               height: widget.height ?? 7.w,
//               width: width,
//               decoration: BoxDecoration(
//                 color: widget.currentValue == null || widget.currentValue == 0
//                     ? AppColors.white
//                     : widget.color ?? AppColors.red,
//                 borderRadius: const BorderRadius.only(
//                     bottomLeft: Radius.circular(10),
//                     topLeft: Radius.circular(10),
//                     topRight: Radius.circular(10),
//                     bottomRight: Radius.circular(10)),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }

//   // Method to calculate width based on currentValue and animate it smoothly
//   void createMethod() {
//     if (widget.max != null && widget.min != null && widget.currentValue != null) {
//       double minMax = widget.max! - widget.min!;
//       double percent = (widget.currentValue! - widget.min!) / minMax;

//       double mediaWidth = widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3;

//       double targetWidth = mediaWidth * percent;

//       // Create a Tween to smoothly interpolate between current width and target width
//       // Using a smoother curve for more fluid transition
//       _widthAnimation = Tween<double>(begin: width, end: targetWidth).animate(
//         CurvedAnimation(
//           parent: _controller,
//           curve: Curves.easeInOutSine, // Use a sine curve for smoother transitions
//         ),
//       );

//       if (!_controller.isAnimating) {
//         _controller.forward(from: 0); // Start the animation if not already running
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose(); // Dispose of the animation controller to avoid memory leaks
//     super.dispose();
//   }
// }
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../utils/app_colors/app_colors.dart';

// class CustomSlider extends StatefulWidget {
//   const CustomSlider({
//     super.key,
//     this.min,
//     this.max,
//     this.currentValue,
//     this.height,
//     this.currentWidth,
//     this.color,
//   });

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
//   late double remainingValue;
//   Timer? _timer;

//   @override
//   void initState() {
//     super.initState();
//     remainingValue = widget.currentValue ?? (widget.max ?? 0);
//     _startTimer();
//   }

//   @override
//   Widget build(BuildContext context) {
//     double min = widget.min ?? 0;
//     double max = widget.max ?? 100;
//     double percent = (remainingValue - min) / (max - min);

//     double mediaWidth = widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3;
//     double currentWidth = mediaWidth * percent;

//     print('Remaining Value: $remainingValue');
//     print('Current Width: $currentWidth');

//     return Stack(
//       children: [
//         // Background slider container
//         Container(
//           width: mediaWidth,
//           height: widget.height ?? 7.w,
//           decoration: BoxDecoration(
//             color: AppColors.white,
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//         // Slider fill (decreasing width)
//         Container(
//           height: widget.height ?? 7.w,
//           width: currentWidth.clamp(0, mediaWidth),
//           decoration: BoxDecoration(
//             color: remainingValue > min ? (widget.color ?? Colors.red) : Colors.white,
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//       ],
//     );
//   }

//   void _startTimer() {
//     _timer = Timer.periodic(const Duration(milliseconds: 10), (timer) {
//       setState(() {
//         if (remainingValue > (widget.min ?? 0)) {
//           remainingValue -= 10;
//           if (remainingValue <= (widget.min ?? 0)) {
//             remainingValue = widget.min ?? 0;
//             _timer?.cancel();
//           }
//         }
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }
// }
