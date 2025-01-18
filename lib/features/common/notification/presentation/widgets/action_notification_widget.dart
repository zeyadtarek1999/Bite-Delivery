import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';

class ActionNotificationWidget extends StatelessWidget {
  final Map<String, dynamic> notification;

  const ActionNotificationWidget({super.key, required this.notification});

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
                height: 1.24,fontSize: 16.sp
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: List.generate(
                notification["actions"].length,
                    (actionIndex) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: actionIndex == 0 ? 0 : 8.w,
                      right: actionIndex == 0 ? 8.w : 0,
                    ),
                    child: actionIndex == 1
                        ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: BorderSide(
                              color: AppColors.mainColor, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        onPressed: () {},
                        child: Text(
                          notification["actions"][actionIndex],
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: AppColors.mainColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                        : Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        onPressed: () {},
                        child: Text(
                          notification["actions"][actionIndex],
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
