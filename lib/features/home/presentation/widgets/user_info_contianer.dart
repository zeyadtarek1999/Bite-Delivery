import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';

class UserInfoContainer extends StatelessWidget {
  final String userName;
  final String branchInfo;
  final VoidCallback onPressed;

  const UserInfoContainer({
    Key? key,
    required this.userName,
    required this.branchInfo,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(  vertical: 12.h),
      child: Container(
         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.containerColor, // Background color
          borderRadius: BorderRadius.circular(15.r), // Circular border
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left Icon
           Assets.icons.delivary.svg(width: 45.w,height: 45.w
           ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userName,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                    overflow: TextOverflow.ellipsis, // Handle overflow with ellipsis
                    maxLines: 1, // Limit to a single line
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Assets.icons.homeIcon2.svg(  color: AppColors.mainColor
                      ),                  SizedBox(width: 8.h),

                      Text(
                        branchInfo,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w300,
                          color: AppColors.white,
                        ),
                        overflow: TextOverflow.ellipsis, // Handle overflow with ellipsis
                        maxLines: 1, // Limit to a single line
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Right Icon button
            GestureDetector(
              onTap: onPressed,
              child:          Assets.icons.logoutIcon.svg(),

            ),
          ],
        ),
      ),
    );
  }
}
