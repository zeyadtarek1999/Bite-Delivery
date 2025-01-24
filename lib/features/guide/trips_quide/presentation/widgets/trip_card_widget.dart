import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'package:satourz/shared_widgets/delete_pop_up/delete_bottom_sheet.dart';
import '../../../../../core/services/dotline_services.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class TripCardWidgetGuide extends StatelessWidget {
  final List<String> cities;
  final String tripDate;
  final String deleteConfirmationMessage;
  final String imageUrl;
  final String guideName;
  final VoidCallback onDetailsPressed;

  const TripCardWidgetGuide({
    super.key,
    required this.cities,
    required this.tripDate,
    required this.deleteConfirmationMessage,
    required this.imageUrl,
    required this.guideName,
    required this.onDetailsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2.w, vertical: 8.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lineColor, width: 1.0),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 9.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    child: Row(
                      children: [
                        CachedNetworkImageWidget(
                          url: imageUrl,
                          height: 25.h,
                          width: 25.h,
                          radius: 25,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          LocaleKeys.tourist_name.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.hintColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0.w),
                child: GestureDetector(
                  onTap: () {
                    showDeleteConfirmationBottomSheet(
                      context: context,
                      confirmationMessage: deleteConfirmationMessage,
                      onDelete: () {
                        log("Trip deleted!");
                      },
                    );
                  },
                  child: Assets.icons.delete.svg(),
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Text(
              guideName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
            child: Row(
              children: [
                Assets.icons.location.svg(
                    colorFilter:
                    ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn)),
                SizedBox(width: 4.w),
                Text(
                  LocaleKeys.destinations.tr(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.hintColor,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: DotLineService.buildCityConnections(cities, context),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Row(
              children: [
                Assets.icons.calender.svg(
                  colorFilter:
                  ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
                ),
                SizedBox(width: 4.w),
                Text(
                  LocaleKeys.trip_date.tr(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.hintColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Text(
              tripDate,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.red,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Divider(
            color: AppColors.lineColor,
            thickness: 1.0,
            height: 0.0,
          ),
          SizedBox(height: 5.h),
          Align(
            alignment: Alignment.center,
            child: TextButton(
              onPressed: onDetailsPressed,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
              ),
              child: Text(
                LocaleKeys.details.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.mainColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SizedBox(height: 5.h),
        ],
      ),
    );
  }
}
