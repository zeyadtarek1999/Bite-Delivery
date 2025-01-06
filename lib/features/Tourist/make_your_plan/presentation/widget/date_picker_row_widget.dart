import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class DatePickerRow extends StatelessWidget {
  const DatePickerRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MakeYourPlanCubit, MakeYourPlanState>(
      listener: (context, state) {},
      builder: (context, state) {
        final selectedDate = context.read<MakeYourPlanCubit>().selectedDate;

        String day = selectedDate?.day.toString().padLeft(2, '0') ?? '00';
        String month = selectedDate?.month.toString().padLeft(2, '0') ?? '00';
        String year = selectedDate?.year.toString() ?? '0000';

        bool isDateSelected = selectedDate != null;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              LocaleKeys.trip_start_date.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                color: AppColors.black,
              ),
            ),
             Row(
               children: [
                 GestureDetector(
                  onTap: () => _selectDate(context),
                  child: _buildDateContainer(year, isYear: true, isHint: !isDateSelected ,context: context),
                             ),
                               SizedBox(width: 8.w),
                             GestureDetector(
                  onTap: () => _selectDate(context),
                  child: _buildDateContainer(month, isHint: !isDateSelected,context: context),
                             ),
                 SizedBox(width: 8.w),
                             GestureDetector(
                  onTap: () => _selectDate(context),
                  child: _buildDateContainer(day, isHint: !isDateSelected,context: context),
                             ),
               ],
             ),
          ],
        );
      },
    );
  }

  Widget _buildDateContainer(String value, {bool isYear = false, bool isHint = false ,required BuildContext context}) {
    return Container(
      width: isYear ? 60.w : 40.w,
      height: 40.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondColor, width: 1.2),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Text(
        value,

        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w400,
          fontSize: isYear ? 16.sp : 14.sp,
          color: isHint ? AppColors.hintColor : Colors.black,
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      locale: const Locale('ar'),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            dialogBackgroundColor: Colors.white,
            colorScheme: ColorScheme.light(
              primary: AppColors.mainColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.mainColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      context.read<MakeYourPlanCubit>().pickDate(pickedDate);
    }
  }

}
