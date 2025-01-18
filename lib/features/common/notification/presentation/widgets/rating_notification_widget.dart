import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';

class RatingNotificationWidget extends StatelessWidget {
  final Map<String, dynamic> notification;

  const RatingNotificationWidget({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notification["message"],
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.black,
                height: 1.5,
              ),
            ),
            SizedBox(height: 8.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'التقييم: ',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.hintColor,
                    fontWeight: FontWeight.w700
                  ),
                ),
                SizedBox(height: 4.h,),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 20.sp),

                    Text(
                      '${notification["rating"]}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.hintColor,
                      ),
                    ),    ],
                ),
                Text(
                  notification["message"],
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.hintColor,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
