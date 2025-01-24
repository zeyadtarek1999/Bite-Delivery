import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/manager/reservation_tourist_cubit.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/widgets/reservation_section_widget.dart';
import 'package:satourz/features/guide/trips_quide/presentation/manager/trips_guide_cubit.dart';
import 'package:satourz/features/guide/trips_quide/presentation/widgets/trip_sections_details.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';


class TripsGuidesScreens extends StatelessWidget {
  const TripsGuidesScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TripsGuideCubit>()..loadReservations(),
      child: Scaffold(
        backgroundColor: AppColors.thirdTextColor,
        appBar: CustomAppBar(
          showBackArrow: false,
          title: LocaleKeys.your_trips.tr(),
          showLanguageButton: false,
          showTitle: true,
        ),
        body: BlocBuilder<TripsGuideCubit, TripsGuideState>(
          builder: (context, state) {
            if (state is TripsGuideLoaded) {
              final showTomorrowSection = state.reservationsTomorrow.isNotEmpty;
              final showUpcomingSection = state.upcomingReservations.isNotEmpty;

              if (!showTomorrowSection && !showUpcomingSection) {
                return Center(
                  child: Assets.images.emptyImage.svg(
                    fit: BoxFit.contain,
                  ),
                );
              }

              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  SizedBox(height: 8.h),
                  SizedBox(height: 8.h),
                  if (showTomorrowSection)
                    TripSectionsDetails(
                      title: LocaleKeys.trip_tomorrow.tr(),
                      reservations: state.reservationsTomorrow,
                      onDetailsPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.tripDetailsGuideScreen,
                          arguments: {
                            'appBarTitle': LocaleKeys.trip_tomorrow.tr(),
                          },
                        );
                      },
                    ),
                  if (showUpcomingSection)
                    TripSectionsDetails(
                      title: LocaleKeys.upcoming_trips.tr(),
                      reservations: state.upcomingReservations,
                      onDetailsPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.tripDetailsGuideScreen,
                          arguments: {
                            'appBarTitle': LocaleKeys.upcoming_trips.tr(),
                          },
                        );
                      },
                    ),

                  SizedBox(height: 50.h,)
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
