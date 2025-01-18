import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';

class PreviousTripsWidget extends StatelessWidget {
  final VoidCallback onTap;

  const PreviousTripsWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
      ),
      child: ListTile(
        leading: Assets.icons.map.svg(
          colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
          width: 24.w,
          height: 24.h,
        ),
        title: Text(
          "الرحلات السابقة",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                color: AppColors.hintColor,
              ),
        ),
        trailing: Assets.icons.arrowLeft.svg(),
        onTap: onTap,
      ),
    );
  }
}
