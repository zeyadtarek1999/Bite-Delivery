import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui' as ui;

import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';

class PhoneInputField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final Function(String)? onChanged;

  const PhoneInputField({
    super.key,
    required this.hintText,
    required this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.none,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: AppColors.lineColor),
          filled: true,
          fillColor: AppColors.brown,
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Assets.icons.saudiArabiaLogo.image(),
                SizedBox(width: 8.w),
                Text('+966', style: TextStyle(color: AppColors.lineColor)),
                VerticalDivider(
                  color: AppColors.lineColor,
                  thickness: 2.w,
                ),
              ],
            ),
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
          border: InputBorder.none,
          // No border
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide:
                BorderSide(color: AppColors.brown),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide:
                BorderSide(color: AppColors.brown),
          ),
        ),
      ),
    );
  }
}
