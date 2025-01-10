import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';

class SectionContainer extends StatelessWidget {
  final String title;
  final String svgIcon;
  final Widget child;
  final bool circularBorder;
  final bool showIcon;
  final bool showViewAll;

  const SectionContainer({
    required this.title,
    required this.svgIcon,
    required this.child,
    this.circularBorder = false,
    this.showIcon = true,
    this.showViewAll = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0.w),
      margin: EdgeInsets.only(bottom: 10.0.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: circularBorder
            ? BorderRadius.only(
                topLeft: Radius.circular(12.0.r),
                topRight: Radius.circular(12.0.r),
              )
            : BorderRadius.zero,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            title: title,
            svgIcon: svgIcon,
            showIcon: showIcon,
            showViewAll: showViewAll, // Pass showViewAll to SectionTitle
          ),
          Divider(color: AppColors.lineColor),
          SizedBox(height: 9.h),
          child,
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String svgIcon;
  final bool showIcon;
  final bool showViewAll;

  const SectionTitle({
    required this.title,
    required this.svgIcon,
    this.showIcon = true,
    this.showViewAll = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                if (showIcon)
                  SvgPicture.asset(
                    svgIcon,
                    width: 25.w,
                    height: 25.w,
                    colorFilter: ColorFilter.mode(
                      AppColors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                if (showIcon) SizedBox(width: 8.w),
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                        color: AppColors.black,
                      ),
                ),
              ],
            ),
            Row(
              children: [
                if (showViewAll) SizedBox(height: 8.h),
                // Adds spacing between title and "View All"
                if (showViewAll)
                  GestureDetector(
                    onTap: () {
                      // Add your "View All" navigation logic here
                    },
                    child: Text(
                      'View All',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                            color: AppColors.mainColor, // Use a highlight color
                          ),
                    ),
                  ),
              ],
            )
          ],
        ),
      ],
    );
  }
}
