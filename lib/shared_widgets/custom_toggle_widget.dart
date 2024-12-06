import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart'; // Make sure you have your color references here.

class CustomToggleSwitch extends StatefulWidget {
  final bool value;
  final Function(bool) onChanged;

  const CustomToggleSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  CustomToggleSwitchState createState() => CustomToggleSwitchState();
}

class CustomToggleSwitchState extends State<CustomToggleSwitch> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 50.w,
        height: 30.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          color: widget.value ? AppColors.mainColor : AppColors.lineColor,
        ),
        child: Padding(
          padding: EdgeInsets.all(4.0.w),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 200),
            alignment: widget.value ? Alignment.centerLeft : Alignment.centerRight,
            child: Container(
              width: 22.w,
              height: 22.w,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
