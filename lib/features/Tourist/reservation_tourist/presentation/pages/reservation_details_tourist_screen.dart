import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/manager/reservation_tourist_cubit.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/widgets/reservation_details_section_widget.dart';
 import 'package:satourz/gen/assets.gen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'package:satourz/shared_widgets/delete_pop_up/delete_bottom_sheet.dart';

class ReservationDetailsTouristScreen extends StatelessWidget {
  const ReservationDetailsTouristScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments =
    ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final appBarTitle = arguments?['appBarTitle'] ?? LocaleKeys.reservation_details.tr();

    return BlocProvider(
      create: (context) => ReservationTouristCubit()..loadReservations(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: CustomAppBar(
            showBackArrow: true,
            title: appBarTitle,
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
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10.h),
                          Text(LocaleKeys.trip_details.tr()),
                          Divider(color: AppColors.lineColor),

                          SizedBox(height: 10.h),
                          ReservationDetailsSectionWidget(
                            svgIconPath: Assets.icons.calender.path,
                            title: LocaleKeys.create_trip.tr(),
                            children: [
                              DetailReservationRowWidget(
                                label: LocaleKeys.trip_start_date.tr(),
                                value: reservation["tripDate"],
                                valueColor: AppColors.red,
                              ),
                              DetailReservationRowWidget(
                                label: LocaleKeys.set_time.tr(),
                                value: reservation["tripStartTime"],
                              ),
                            ],
                          ),

                          // Participants Section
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

                          // Destination Section
                          ReservationDetailsSectionWidget(
                            svgIconPath: Assets.icons.location.path,
                            title: LocaleKeys.select_destination.tr(),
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
                                          reservation["selectedCity"] ??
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
                                          children: reservation["cities"]
                                              .isNotEmpty
                                              ? List.generate(
                                            reservation["cities"].length,
                                                (index) => Text(
                                              '${index + 1}. ${reservation["cities"][index]}',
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
                                reservation["recommendations"].isNotEmpty
                                ? reservation["recommendations"]
                                .map<Widget>((recommendation) {
                              return Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 40.w, vertical: 4.h),
                                child: Row(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text('• ',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                            fontWeight: FontWeight.bold)),
                                    Expanded(
                                      child: Text(recommendation,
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
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium),
                              )
                            ],
                          ),

                          // Price Section
                          ReservationDetailsSectionWidget(
                            svgIconPath: Assets.icons.moneyIcon.path,
                            title: LocaleKeys.trip_price.tr(),
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 4.h),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '•', // Bullet point
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.sp,
                                        color: AppColors.black,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        reservation["totalCost"],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13.sp,
                                          color: AppColors.black,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          // Trip Guide Section
                          ReservationDetailsSectionWidget(
                            useNetworkImage: true,
                            networkImageUrl: reservation["imageUrl"],
                            title: LocaleKeys.trip_guide.tr(),
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 4.h),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '•', // Bullet point
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.sp,
                                        color: AppColors.black,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        reservation["guideName"],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13.sp,
                                          color: AppColors.black,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),

                  // Floating Delete Button
                  Positioned(
                    bottom: 20.h,
                    left: 16.w,
                    child: FloatingActionButton(
                      backgroundColor: AppColors.white,
                      elevation: 1,
                      onPressed: () {
                        showDeleteConfirmationBottomSheet(
                          context: context,
                          confirmationMessage:
                          LocaleKeys.delete_confirmation.tr(),
                          onDelete: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(LocaleKeys.delete_success.tr())),
                            );
                          },
                        );
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(color: AppColors.lineColor, width: 1.5),
                      ),
                      child: Assets.icons.delete.svg(),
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
