import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';

void showGuideProposalBottomSheet(BuildContext context, List<String> points) {
  showModalBottomSheet(
    backgroundColor: AppColors.white,
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(20.r),
      ),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Center(
              child: Text(
                LocaleKeys.show_guide_proposal.tr(),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            // Bulleted List
            ListView.builder(
              shrinkWrap: true,
              itemCount: points.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Bullet Point
                      Padding(
                        padding: EdgeInsets.only(top: 3.h),
                        child: Icon(
                          Icons.square,
                          size: 6.sp,
                          color: AppColors.black,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      // Description
                      Expanded(
                        child: Text(
                          points[index],
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 16.h),
            // Close Button

          ],
        ),
      );
    },
  );
}
