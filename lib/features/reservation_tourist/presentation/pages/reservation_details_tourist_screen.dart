import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/trip_details_section.dart';
import 'package:satourz/features/reservation_tourist/presentation/manager/reservation_tourist_cubit.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

class ReservationDetailsTouristScreen extends StatelessWidget {
  const ReservationDetailsTouristScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReservationTouristCubit()..loadReservations(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: CustomAppBar(
            showBackArrow: true,
            title: 'الحجوزات',
            showLanguageButton: false,
            showTitle: true,
          ),
        ),
        body: BlocBuilder<ReservationTouristCubit, ReservationTouristState>(
          builder: (context, state) {
            if (state is ReservationTouristLoaded &&
                state.reservationsTomorrow.isNotEmpty) {
              final reservation = state.reservationsTomorrow.first;

              return Stack(
                children: [
                  Column(
                    children: [
                      SizedBox(height: 20.h),
                      // Trip Details Section
                      TripDetailsSection(
                        svgIconPath: Assets.icons.calender.path,
                        title: LocaleKeys.trip_details.tr(),
                        children: [
                          DetailRowWidget(
                            label: LocaleKeys.trip_date.tr(),
                            value: reservation["tripDate"],
                          ),
                          DetailRowWidget(
                            label: 'اسم المرشد',
                            value: reservation["guideName"],
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      // Destination Section
                      TripDetailsSection(
                        svgIconPath: Assets.icons.location.path,
                        title: LocaleKeys.select_destination.tr(),
                        children: reservation["cities"]
                            .map<Widget>(
                              (city) => Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.0.w,
                              vertical: 4.0.h,
                            ),
                            child: Text(
                              city,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.black,
                              ),
                            ),
                          ),
                        )
                            .toList(),
                      ),
                      SizedBox(height: 16.h),
                      // Recommendations Section
                      TripDetailsSection(
                        svgIconPath: Assets.icons.book.path,
                        title: LocaleKeys.recommendations.tr(),
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                            child: reservation["recommendations"] != null &&
                                reservation["recommendations"].isNotEmpty
                                ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: reservation["recommendations"]
                                  .map<Widget>(
                                    (recommendation) => Row(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '•', // Bullet point
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                        fontSize: 14.sp,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        recommendation.trim(),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                                  .toList(),
                            )
                                : Text(
                              LocaleKeys.no_recommendations.tr(),
                              style:
                              Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Confirm Button

                      SizedBox(height: 20.h),
                    ],
                  ),
                  // Floating Delete Button
                  Positioned(
                    bottom: 80.h,
                    left: 16.w,
                    child: FloatingActionButton(
                      backgroundColor: AppColors.white,
                      elevation: 4,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Assets.icons.delete.svg(),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(color: AppColors.lineColor, width: 1.5),
                      ),
                    ),
                  ),
                ],
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
