import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:get_it/get_it.dart';

class PasswordValidationHints extends StatelessWidget {
  final bool isPasswordValidLength;
  final bool isPasswordValidUpperCase;
  final bool isPasswordValidNumber;

  const PasswordValidationHints({
    super.key,
    required this.isPasswordValidLength,
    required this.isPasswordValidUpperCase,
    required this.isPasswordValidNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Password Length Validation
          Padding(
            padding: EdgeInsets.only(bottom: 8.0.h),
            child: Text(
              LocaleKeys.passwordAtLeast8.tr(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isPasswordValidLength ? AppColors.green : AppColors.white,
              ),
            ),
          ),
          // Uppercase Character Validation
          Padding(
            padding: EdgeInsets.only(bottom: 8.0.h),
            child: Text(
              LocaleKeys.passwordMustHaveUpperCase.tr(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isPasswordValidUpperCase ? AppColors.green : AppColors.white,
              ),
            ),
          ),
          // Numeric Character Validation
          Padding(
            padding: EdgeInsets.only(bottom: 8.0.h),
            child: Text(
              LocaleKeys.passwordMustHaveNumber.tr(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isPasswordValidNumber ? AppColors.green : AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
