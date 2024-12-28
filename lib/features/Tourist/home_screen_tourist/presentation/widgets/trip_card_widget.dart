import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class TripCardWidget extends StatelessWidget {
  const TripCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
     final List<String> places = [
      'place_boulevard',
      'place_boulevard',
      'place_boulevard',
      'place_boulevard',
      'place_boulevard',
    ].take(3).toList();

    return Container(
      padding: EdgeInsets.symmetric(vertical: 7.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.forthTextColor, width: 1.4.w),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.day.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.secondColor),
                ),
                SizedBox(
                  width: 20.w,
                ),
                Text(
                  LocaleKeys.place.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.secondColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(places.length, (index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: CircleAvatar(
                        radius: 9.r,
                        backgroundColor: AppColors.thirdTextColor,
                        child: Text(
                          '${index + 1}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.black),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(
                  width: 8.w,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Column(
                    children: List.generate(places.length, (index) {
                      return Column(
                        children: [
                          CircleAvatar(
                            radius: 3.r,
                            backgroundColor: AppColors.mainColor,
                          ),
                          if (index != places.length - 1)
                            DottedLine(
                              direction: Axis.vertical,
                              dashLength: 2.0,
                              dashColor: AppColors.black,
                              lineLength: 20.h,
                            ),
                        ],
                      );
                    }),
                  ),
                ),
                SizedBox(
                  width: 8.w,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(places.length, (index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: Text(
                          places[index],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.black),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: AppColors.forthTextColor,
            thickness: 1.2.h,
          ),
          SizedBox(
            height: 5.h,
          ),
          Align(
            alignment: Alignment.center,
            child: GestureDetector(
              onTap: () {},
              child: Text(
                LocaleKeys.view_trip.tr(),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.mainColor, fontWeight: FontWeight.w400),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
