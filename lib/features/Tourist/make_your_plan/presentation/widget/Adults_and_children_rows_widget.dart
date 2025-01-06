import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

class AdultsAndChildrenRowsWidget extends StatelessWidget {
  const AdultsAndChildrenRowsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MakeYourPlanCubit, MakeYourPlanState>(
      builder: (context, state) {
        final cubit = context.read<MakeYourPlanCubit>();
        return Column(
          children: [
            _buildRow(
              context,
              LocaleKeys.adults_count.tr(),
              LocaleKeys.above_12_years.tr(),
              LocaleKeys.adults.tr(),
              cubit.adultsCount,
                  (value) => cubit.updateAdultsCount(int.tryParse(value) ?? 0),
            ),
            const SizedBox(height: 16),
            _buildRow(
              context,
              LocaleKeys.children_count.tr(),
              LocaleKeys.below_12_years.tr(),
              LocaleKeys.children.tr(),
              cubit.childrenCount,
                  (value) => cubit.updateChildrenCount(int.tryParse(value) ?? 0),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRow(
      BuildContext context,
      String label,
      String hint,
      String countText,
      int count,
      Function(String) onChanged,
      ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                color: AppColors.black,
              ),
            ),
            Text(
              hint,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                color: AppColors.hintColor,
              ),
            ),
          ],
        ),
        Row(
          children: [
            SizedBox(
              width: 60.w,
              height: 40.h,
              child: TextFormField(
                initialValue: count.toString(),
                onChanged: onChanged,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(color: AppColors.secondColor, width: 0.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(color: AppColors.secondColor, width: 1),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 8.w),
                ),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: count == 0 ? AppColors.hintColor : Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              countText,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                color: AppColors.hintColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
