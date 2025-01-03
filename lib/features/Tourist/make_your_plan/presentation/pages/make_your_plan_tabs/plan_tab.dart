import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:satourz/app.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/adults_and_children_rows_widget.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/create_trip_button_widgert.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/date_picker_row_widget.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/destination_filter_widget.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/plan_section_widget.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/time_picker_row_widget.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';

import '../../widget/recomendation_text_form_field.dart';

class PlanTab extends StatelessWidget {
  const PlanTab({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MakeYourPlanCubit>();

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 9.0.h),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Section: Create Trip
          SectionContainer(
            circularBorder: true,
            title: LocaleKeys.create_trip.tr(),
            svgIcon: Assets.icons.calender.path,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.0.w),
              child: Column(
                children: [
                  const DatePickerRow(),
                  SizedBox(height: 8.h),
                  Divider(color: AppColors.lineColor),
                  SizedBox(height: 8.h),
                  const TimePickerRow(),
                ],
              ),
            ),
          ),
          // Section: Participants
          SectionContainer(
            title: LocaleKeys.participants.tr(),
            svgIcon: Assets.icons.people.path,
            child: const AdultsAndChildrenRowsWidget(),
          ),
          // Section: Select Destination
          SectionContainer(
            title: LocaleKeys.select_destination.tr(),
            svgIcon: Assets.icons.location.path,
            child: const DestinationFilterWidget()
          ),
           SectionContainer(
            title: LocaleKeys.recommendations.tr(),
            svgIcon: Assets.icons.book.path,
            child: RecomendationTextFormField(
              controller: cubit.recommendationController,
            ),
          ),
          CreateTripButtonWidget(
            onPressed: () {
              // Add your button action here
              print('Create Trip Button Pressed');
            },
          ),

          SizedBox(height: 80.h,)

        ],
      ),
    );
  }
}
