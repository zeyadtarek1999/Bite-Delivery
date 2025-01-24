import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart'; // Assuming this is where assets are defined

class OnBoardingPage1 extends StatelessWidget {
  const OnBoardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.0.h),
        child: Column(
          children: [
            SizedBox(height: 40.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Assets.icons.logo.image(),
                SizedBox(width: 16.w),
                Text(
                  'Satourz',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.white ,fontSize: 28.sp ,fontWeight: FontWeight.w400),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            SizedBox(height: 70.h),
            Assets.images.firstimageonboard1.image(width: 250.w, height: 250.h),
            SizedBox(height: 50.h),
            Text(
              LocaleKeys.onboarding_message1.tr(),

              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
