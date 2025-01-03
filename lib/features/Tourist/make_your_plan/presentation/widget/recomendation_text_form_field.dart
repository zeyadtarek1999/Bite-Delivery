import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';

class RecomendationTextFormField extends StatelessWidget {
  final TextEditingController controller;

  const RecomendationTextFormField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.secondColor.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: 150.h,  // Minimum height
              maxHeight: 300.h,  // Maximum scrollable height
            ),
            child: TextFormField(
              controller: controller,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                hintText: 'أدخل خطتك اليومية...',
                hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.hintColor,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.mainTextColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
