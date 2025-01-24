import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';

class UploadCardWidget extends StatelessWidget {
  final String title;
  final String description;
  final BuildContext context;
  final VoidCallback onTap;
  final bool isValid;

  const UploadCardWidget({
    super.key,
    required this.title,
    required this.description,
    required this.context,
    required this.onTap,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColors.brown,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 13.sp,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Assets.icons.attachment.svg(),
                ],
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 11.sp,
              color: isValid ? AppColors.green : AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
