import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class FilterDestinationBottomSheet extends StatelessWidget {
  const FilterDestinationBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MakeYourPlanCubit, MakeYourPlanState>(
      listener: (context, state) {
         if (state is MakeYourPlanSheetDestinationToggled) {
          log('Selected city: ${state.selectedCity}');
        }
      },
      builder: (context, state) {
        final cubit = context.read<MakeYourPlanCubit>();

        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                LocaleKeys.choose_city.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              Divider(color: AppColors.lineColor),
              SizedBox(height: 8.h),
              // Radio List
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: cubit.filteredDestinations.length,
                  itemBuilder: (context, index) {
                    final city = cubit.filteredDestinations[index];

                    return RadioListTile<String>(
                      value: city,
                      groupValue: cubit.selectedCity,
                      onChanged: (value) {
                        if (value != null) {
                          cubit.toggleSheetDestination(value);
                        }
                      },
                      title: Text(
                        city,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.black,
                        ),
                      ),
                      activeColor: AppColors.mainColor,
                      contentPadding: EdgeInsets.zero,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
