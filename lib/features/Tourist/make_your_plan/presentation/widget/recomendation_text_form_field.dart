import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class RecomendationTextFormField extends StatelessWidget {
  const RecomendationTextFormField({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MakeYourPlanCubit>();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.secondColor.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Scrollbar(
        controller: cubit.recommendationControllerScroll,
        thumbVisibility: true,
        child: SingleChildScrollView(
          controller: cubit.recommendationControllerScroll,
          scrollDirection: Axis.vertical,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: 150.h,
              maxHeight: 300.h,
            ),
            child: TextFormField(
              controller: cubit.recommendationController,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                hintText: LocaleKeys.enter_daily_plan.tr(),
                hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.hintColor,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.mainTextColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
