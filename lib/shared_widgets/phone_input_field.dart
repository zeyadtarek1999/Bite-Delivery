import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui' as ui;

import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';

class PhoneInputField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;

  const PhoneInputField({
    super.key,
    required this.hintText,
    required this.controller,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: TextFormField(
        style: Theme.of(context)
            .textTheme
            .bodyMedium!
            .copyWith(color: AppColors.white),
        controller: controller,
        keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.done,
        onChanged: onChanged,
        onFieldSubmitted: (_) {
          FocusScope.of(context).unfocus();
        },
        validator: validator, // Use validator here
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(color: AppColors.lineColor),
          filled: true,
          fillColor: AppColors.brown,
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(width: 8.w),
                Assets.icons.saudiArabiaLogo.image(width: 24.w, height: 24.h),
                SizedBox(width: 8.w),
                Text('+966', style: TextStyle(color: AppColors.lineColor)),
                Container(
                  height: 20.h,
                  margin: EdgeInsets.symmetric(horizontal: 8.w),
                  child: VerticalDivider(
                    color: AppColors.lineColor,
                    thickness: 1.5.w,
                  ),
                ),
              ],
            ),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
          border: InputBorder.none,
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.r),
            borderSide: BorderSide(color: AppColors.brown),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.r),
            borderSide: BorderSide(color: AppColors.error ,),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.r),
            borderSide: BorderSide(color: AppColors.brown),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.r),
            borderSide: BorderSide(color: AppColors.brown),
          ),
        ),
      ),
    );
  }
}
