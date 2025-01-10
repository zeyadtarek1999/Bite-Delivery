import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/trip_details_section.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';

class TripDetailsScreen extends StatelessWidget {
  const TripDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: AppBar(
          automaticallyImplyLeading: false,
          surfaceTintColor: AppColors.white,
          title: Text(
            LocaleKeys.trip_details.tr(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 25.sp,
            ),
          ),
          centerTitle: true,
          backgroundColor: AppColors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.black),
          flexibleSpace: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.lineColor,
                  width: 1,
                ),
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<MakeYourPlanCubit, MakeYourPlanState>(
        builder: (context, state) {
          final cubit = context.read<MakeYourPlanCubit>();
          final timePeriod =
          cubit.isAm ? LocaleKeys.am.tr() : LocaleKeys.pm.tr();

          return Column(
            children: [
              SizedBox(height: 20.h),
              // Trip Creation Section
              TripDetailsSection(
                svgIconPath: Assets.icons.calender.path,
                title: LocaleKeys.create_trip.tr(),
                children: [
                  DetailRowWidget(
                    label: LocaleKeys.trip_start_date.tr(),
                    value: cubit.selectedDate != null
                        ? DateFormat.yMMMd().format(cubit.selectedDate!)
                        : LocaleKeys.no_start_date.tr(),
                  ),
                  DetailRowWidget(
                    label: LocaleKeys.set_time.tr(),
                    value: cubit.selectedTime != null
                        ? '${cubit.selectedTime.format(context)} $timePeriod'
                        : LocaleKeys.no_time.tr(),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              // Participants Section
              TripDetailsSection(
                svgIconPath: Assets.icons.people.path,
                title: LocaleKeys.participants.tr(),
                children: [
                  DetailRowWidget(
                    label: LocaleKeys.adults_count.tr(),
                    value: cubit.adultsCount > 0
                        ? '${cubit.adultsCount} ${LocaleKeys.adults.tr()}'
                        : LocaleKeys.no_adults.tr(),
                  ),
                  DetailRowWidget(
                    label: LocaleKeys.children_count.tr(),
                    value: cubit.childrenCount > 0
                        ? '${cubit.childrenCount} ${LocaleKeys.children.tr()}'
                        : LocaleKeys.no_children.tr(),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              // Destination Section
              TripDetailsSection(
                svgIconPath: Assets.icons.location.path,
                title: LocaleKeys.select_destination.tr(),
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Selected City
                        Expanded(
                          flex: 1,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              cubit.selectedCity ?? LocaleKeys.no_destinations.tr(),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 16.sp,
                                color: AppColors.hintColor,
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ),
                        // Numbered List of Destinations
                        Expanded(
                          flex: 1,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: cubit.selectedDestinations.isNotEmpty
                                  ? List.generate(
                                cubit.selectedDestinations.length,
                                    (index) => Text(
                                  '${index + 1}. ${cubit.selectedDestinations[index]}',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12.sp,
                                    color: AppColors.black,
                                  ),
                                ),
                              )
                                  : [
                                Text(
                                  LocaleKeys.no_destinations.tr(),
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
              SizedBox(height: 16.h),
              // Recommendations Section
              TripDetailsSection(
                svgIconPath: Assets.icons.book.path,
                title: LocaleKeys.recommendations.tr(),
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                    child: cubit.recommendationController.text.isNotEmpty
                        ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: cubit.recommendationController.text
                          .split('\n')
                          .map(
                            (recommendation) => Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '•', // Bullet point
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Text(
                                recommendation.trim(),
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Confirm Button and Delete Icon
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomElevatedButtonWidget(
                        btnWidth: double.infinity,
                        btnHeight: 50.h,
                        text: LocaleKeys.confirm_trip.tr(),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.successScreen,
                            arguments: {
                              'message': LocaleKeys.success_trip_creation.tr(),
                              'route': AppRoutes.homeLayoutTourist,
                            },
                          );                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.lineColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(12.0.r),
                      ),
                      child: IconButton(
                        icon: Assets.icons.delete.svg(),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        splashRadius: 24.0.r,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
            ],
          );
        },
      ),
    );
  }
}
