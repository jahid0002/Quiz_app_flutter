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
  double width = 0;
  late AnimationController _controller;
  late Animation<double> _animation;
  double _animatedHeight = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true); // This will make it animate up and down
    _animation = Tween<double>(begin: 0, end: 15).animate(_controller)
      ..addListener(() {
        setState(() {
          _animatedHeight = _animation.value;
        });
      });
  }

  @override
  Widget build(BuildContext context) {
    createMethod();
    return Stack(
      children: [
        Container(
          width: widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3,
          height: widget.height ?? 7.w,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        Positioned(
          bottom: _animatedHeight, // Control vertical movement
          child: Container(
            height: widget.height ?? 7.w,
            width: width,
            decoration: BoxDecoration(
              color: widget.currentValue == null || widget.currentValue == 0
                  ? AppColors.white
                  : widget.color ?? AppColors.red,
              borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(10), topLeft: Radius.circular(10)),
            ),
          ),
        ),
      ],
    );
  }

  void createMethod() {
    if (widget.max != null &&
        widget.min != null &&
        widget.currentValue != null) {
      double minMax = widget.max! - widget.min!;

      double percent = minMax / widget.currentValue!;

      double mediaHight =
          widget.currentWidth ?? MediaQuery.sizeOf(context).width / 3;

      width = mediaHight / percent;

      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // Always dispose animation controllers
    super.dispose();
  }
}
