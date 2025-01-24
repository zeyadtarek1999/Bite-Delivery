import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/guide/home_screen_guide/presentation/widgets/offer_button_widget.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/widgets/reservation_details_section_widget.dart';

class TourDetailsGuide extends StatelessWidget {
  const TourDetailsGuide({super.key});

  @override
  Widget build(BuildContext context) {
     final reservation = {
      "tripDate": "12/01/2025",
      "tripStartTime": "10:00 AM",
      "adults": 2,
      "children": 2,
      "selectedCity": "الرياض",
      "cities": ["الدرعية", "شارع التحلية", "البوليفارد", "الرياض Zoo"],
      "recommendations": [
        "زيارة معالم الرياض التاريخية",
        "استكشاف المعالم الثقافية",
        "التسوق في المراكز التجارية",
      ],
      "totalCost": "1500 ريال",
      "guideName": "أحمد العقيلي",
      "imageUrl": "https://via.placeholder.com/150"
    };

    return Scaffold(
      backgroundColor: AppColors.thirdTextColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(
          showBackArrow: true,
          title: LocaleKeys.trip_details.tr(),
          showLanguageButton: false,
          showTitle: true,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 14.h,
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0.w),
                    child: Text(LocaleKeys.trip_details.tr()),
                  ),
                  Divider(color: AppColors.lineColor),

                  SizedBox(height: 10.h),
                  ReservationDetailsSectionWidget(
                    svgIconPath: Assets.icons.profile.path,
                    title: LocaleKeys.personal_details.tr(),
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 25.0.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                             Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                 CachedNetworkImageWidget(
                                  url:
                                      'https://randomuser.me/api/portraits/men/1.jpg',
                                  height: 40.r,
                                  width: 40.r,
                                  radius: 40.r,
                                ),
                                SizedBox(width: 8.w),
                                 Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'رامي الثبيت',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.black,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(
                                      width: 25.w,
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          size: 14.sp,
                                          color: Colors.amber,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          '4.5',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                fontSize: 12.sp,
                                                color: AppColors.hintColor,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            GestureDetector(
                              onTap: () {},
                              child: Assets.icons.chat2.svg(
                                width: 24.w,
                                height: 24.h,
                                colorFilter: ColorFilter.mode(
                                  AppColors.mainColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ReservationDetailsSectionWidget(
                    svgIconPath: Assets.icons.calender.path,
                    title: LocaleKeys.trip_date.tr(),
                    children: [
                      DetailReservationRowWidget(
                        label: LocaleKeys.trip_start_date.tr(),
                        value: reservation["tripDate"] as String,
                        valueColor: AppColors.red,
                      ),
                      DetailReservationRowWidget(
                        label: LocaleKeys.set_time.tr(),
                        value: reservation["tripStartTime"] as String,
                      ),
                    ],
                  ),

                   ReservationDetailsSectionWidget(
                    svgIconPath: Assets.icons.people.path,
                    title: LocaleKeys.participants.tr(),
                    children: [
                      DetailReservationRowWidget(
                        label: LocaleKeys.adults_count.tr(),
                        value:
                            '${reservation["adults"]} ${LocaleKeys.adults.tr()}',
                      ),
                      DetailReservationRowWidget(
                        label: LocaleKeys.children_count.tr(),
                        value:
                            '${reservation["children"]} ${LocaleKeys.children.tr()}',
                      ),
                    ],
                  ),

                   ReservationDetailsSectionWidget(
                    svgIconPath: Assets.icons.location.path,
                    title: LocaleKeys.destinations.tr(),
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 1,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  reservation["selectedCity"] as String? ??
                                      LocaleKeys.no_destinations.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 16.sp,
                                        color: AppColors.hintColor,
                                      ),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: reservation["cities"] != null &&
                                          (reservation["cities"] as List)
                                              .isNotEmpty
                                      ? List.generate(
                                          (reservation["cities"] as List)
                                              .length,
                                          (index) => Text(
                                            '${index + 1}. ${(reservation["cities"] as List)[index] as String}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.normal,
                                                  fontSize: 12.sp,
                                                  color: AppColors.black,
                                                ),
                                          ),
                                        )
                                      : [
                                          Text(
                                            LocaleKeys.no_destinations.tr(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.normal,
                                                  fontSize: 12.sp,
                                                  color: AppColors.black,
                                                ),
                                          ),
                                        ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Recommendations Section
                  ReservationDetailsSectionWidget(
                    svgIconPath: Assets.icons.book.path,
                    title: LocaleKeys.recommendations.tr(),
                    children: reservation["recommendations"] != null &&
                            (reservation["recommendations"] as List).isNotEmpty
                        ? (reservation["recommendations"] as List)
                            .map<Widget>((recommendation) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 40.w, vertical: 4.h),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('• ',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold)),
                                  Expanded(
                                    child: Text(recommendation as String,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontSize: 14.sp)),
                                  ),
                                ],
                              ),
                            );
                          }).toList()
                        : [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 40.w),
                              child: Text(
                                LocaleKeys.no_recommendations.tr(),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            )
                          ],
                  ),

                  // Price Section
                  ReservationDetailsSectionWidget(
                    svgIconPath: Assets.icons.idea.path,
                    title: LocaleKeys.suggestions.tr(),
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 25.w, vertical: 8.h),
                        child: Container(
                          height: 150.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.secondColor,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: LocaleKeys.add_suggestions_hint.tr(),
                                hintStyle: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppColors.hintColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                                border: InputBorder.none,
                              ),
                              maxLines: null,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding:
                        EdgeInsets.only(top: 12.h, left: 12.w, right: 12.w),
                    child: OfferButtonWidget(
                      onButtonPressed: () {},
                      buttonText: LocaleKeys.submit_offer.tr(),
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
