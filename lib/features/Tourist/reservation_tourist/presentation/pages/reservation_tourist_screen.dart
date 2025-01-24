import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
 import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/manager/reservation_tourist_cubit.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/widgets/reservation_section_widget.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
  import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';


class ReservationTouristScreen extends StatelessWidget {
  const ReservationTouristScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ReservationTouristCubit>()..loadReservations(),
      child: Scaffold(
        backgroundColor: AppColors.thirdTextColor,
        appBar: CustomAppBar(
          showBackArrow: false,
          title: LocaleKeys.reservations.tr(),
          showLanguageButton: false,
          showTitle: true,
        ),
        body: BlocBuilder<ReservationTouristCubit, ReservationTouristState>(
          builder: (context, state) {
            if (state is ReservationTouristLoaded) {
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
                    SectionContainerWidget(
                      title: LocaleKeys.tomorrow_trip.tr(),
                      reservations: state.reservationsTomorrow,
                      onDetailsPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.reservationDetailsTouristScreen,
                          arguments: {
                            'appBarTitle': LocaleKeys.tomorrow_trip.tr(),
                          },
                        );
                      },
                    ),
                  if (showUpcomingSection)
                    SectionContainerWidget(
                      title: LocaleKeys.upcoming_trips.tr(),
                      reservations: state.upcomingReservations,
                      onDetailsPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.reservationDetailsTouristScreen,
                          arguments: {
                            'appBarTitle': LocaleKeys.upcoming_trips.tr(),
                          },
                        );
                      },
                    ),
                  SizedBox(height: 50.h),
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
