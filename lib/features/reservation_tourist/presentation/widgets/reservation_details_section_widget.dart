import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:satourz/core/utils/app_colors.dart';

import 'package:satourz/shared_widgets/cached_network_image_widget.dart';

class ReservationDetailsSectionWidget extends StatelessWidget {
  final String? svgIconPath;
  final String? networkImageUrl;
  final String title;
  final List<Widget> children;
  final bool useNetworkImage;

  const ReservationDetailsSectionWidget({
    super.key,
    this.svgIconPath,
    this.networkImageUrl,
    required this.title,
    required this.children,
    this.useNetworkImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0.w),
          child: Row(
            children: [
              if (useNetworkImage && networkImageUrl != null)
                CachedNetworkImageWidget(
                  url: networkImageUrl!,
                  height: 20.h,
                  width: 20.w,
                  radius: 25.0,
                )
              else if (svgIconPath != null)
                SvgPicture.asset(
                  svgIconPath!,
                  colorFilter: ColorFilter.mode(
                    AppColors.black,
                    BlendMode.srcIn,
                  ),
                  width: 20.w,
                  height: 20.h,
                ),
              SizedBox(width: 8.w),
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        ...children,
        SizedBox(height: 7.h),
        Divider(color: AppColors.lineColor),
      ],
    );
  }
}

class DetailReservationRowWidget extends StatelessWidget {
  final String label;
  final String value;
  final Color? labelColor;
  final Color? valueColor;

  const DetailReservationRowWidget({
    super.key,
    required this.label,
    required this.value,
    this.labelColor,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 20.w),
      child: Row(
         crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            flex: 2,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 13.sp,
                color: labelColor ?? AppColors.hintColor,
              ),
              overflow: TextOverflow.ellipsis,              ),
          ),
           Flexible(
            flex: 3,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 13.sp,
                  color: valueColor ?? AppColors.black,
                ),
                overflow: TextOverflow.ellipsis,          ),
            ),
          ),
        ],
      ),
    );
  }
}
