import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class TimePickerRow extends StatelessWidget {
  const TimePickerRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MakeYourPlanCubit, MakeYourPlanState>(
      listener: (context, state) {},
      builder: (context, state) {
        final cubit = context.read<MakeYourPlanCubit>();
        final selectedTime = cubit.selectedTime;
        final isAm = cubit.isAm;

        // Determine if a time has been selected
        final isTimeSelected = selectedTime != TimeOfDay(hour: 0, minute: 0);

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              LocaleKeys.set_time.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    color: AppColors.black,
                  ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () => _selectTime(context),
                  child: Container(
                    width: 70.w,
                    height: 40.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: AppColors.secondColor, width: 1.2),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      isTimeSelected
                          ? "${selectedTime.hourOfPeriod.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')}"
                          : '00:00',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 16.sp,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => cubit.toggleAmPm(),
                  child: Container(
                    width: 50.w,
                    height: 40.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.black,
                        width: 1.2,
                      ),
                      borderRadius: BorderRadius.circular(4.r),
                      color: AppColors.white,
                    ),
                    child: Text(
                      isAm ? LocaleKeys.am.tr() : LocaleKeys.pm.tr(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 16.sp,
                            color: AppColors.mainColor,
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Future<void> _selectTime(BuildContext context) async {
    final cubit = context.read<MakeYourPlanCubit>();
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: cubit.selectedTime,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            dialogBackgroundColor: Colors.white,
            colorScheme: const ColorScheme.light(
              primary: Colors.purple,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.purple,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      cubit.pickTime(pickedTime);
      cubit.setAmPm(pickedTime.period == DayPeriod.am);
    }
  }
}
