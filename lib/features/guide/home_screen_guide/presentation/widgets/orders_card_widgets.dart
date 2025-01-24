import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/services/dotline_services.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/guide/home_screen_guide/presentation/widgets/offer_button_widget.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class OrderCard extends StatelessWidget {
  final String name;
  final double rating;
  final List<String> destinations;
  final String participants;
  final String date;

  const OrderCard({
    super.key,
    required this.name,
    required this.rating,
    required this.destinations,
    required this.participants,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.secondColor,
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(25.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            child: Row(
              children: [
                CachedNetworkImageWidget(
                  url: 'https://picsum.photos/200',
                  height: 48.r,
                  width: 48.r,
                  radius: 48.r,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    name,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.brown,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.star, size: 16.sp, color: Colors.amber),
                    SizedBox(width: 5.w),
                    Text(
                      rating.toString(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.brown,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 14.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: [
                Assets.icons.location.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.hintColor,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  LocaleKeys.directions.tr(),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.hintColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 13.sp,
                      ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: DotLineService.buildCityConnections(destinations, context),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        Assets.icons.calender.svg(
                          colorFilter: ColorFilter.mode(
                            AppColors.hintColor,
                            BlendMode.srcIn,
                          ),
                          width: 15.w,
                          height: 15.w,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          LocaleKeys.trip_date.tr(),
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.hintColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13.sp,
                                  ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      date,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 13.sp,
                          ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        Assets.icons.people.svg(
                          colorFilter: ColorFilter.mode(
                            AppColors.hintColor,
                            BlendMode.srcIn,
                          ),
                          width: 15.w,
                          height: 15.w,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          LocaleKeys.participants.tr(),
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.hintColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13.sp,
                                  ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      participants,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 13.sp,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 15.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.tourDetailsGuide);
              },
              child: Text(
                LocaleKeys.view_trip_details.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 13.sp,
                      color: AppColors.mainColor,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                    ),
              ),
            ),
          ),
          SizedBox(height: 15.h),
          Divider(color: AppColors.secondColor),
          SizedBox(height: 15.h),
          Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: OfferButtonWidget(
              onButtonPressed: () {},
              buttonText: LocaleKeys.submit_offer.tr(),
            ),
          ),
        ],
      ),
    );
  }
}
