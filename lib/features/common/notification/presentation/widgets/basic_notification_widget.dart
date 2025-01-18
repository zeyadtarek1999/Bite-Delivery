import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';

class BasicNotificationWidget extends StatelessWidget {
  final Map<String, dynamic> notification;

  const BasicNotificationWidget({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Text(
          notification["message"],
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.black,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}
