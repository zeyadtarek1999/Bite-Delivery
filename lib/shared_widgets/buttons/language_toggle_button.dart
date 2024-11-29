import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale;

    return InkWell(
      onTap: () {
        if (currentLocale == const Locale('en')) {
          context.setLocale(const Locale('ar'));
        } else {
          context.setLocale(const Locale('en'));
        }
      },
      borderRadius: BorderRadius.circular(8.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 12.w,
          ),
          decoration: BoxDecoration(
            color: AppColors.brown,
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 1),
                blurRadius: 2,
              ),
            ],
          ),
          child: Text(
            currentLocale == const Locale('en') ? 'EN' : 'AR',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.thirdTextColor,
                ),
          ),
        ),
      ),
    );
  }
}
