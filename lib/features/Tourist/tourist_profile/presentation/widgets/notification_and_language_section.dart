import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/manager/profile_tourist_cubit.dart';

class NotificationAndLanguageSection extends StatelessWidget {
  final ProfileTouristLoaded state;
  final ProfileTouristCubit cubit;

  const NotificationAndLanguageSection({
    super.key,
    required this.state,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          _buildNotificationToggle(context),
          SizedBox(height: 12.h),
          _buildLanguageSelector(context),
        ],
      ),
    );
  }

  Widget _buildNotificationToggle(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            Assets.icons.notification.svg(
              colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
              width: 25.w,
              height: 25.h,
            ),
            SizedBox(width: 8.w),
            Text(
              "تشغيل الإشعارات",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                color: AppColors.hintColor,
              ),
            ),
          ],
        ),
        const Spacer(),
        Switch(
          value: state.notificationsEnabled,
          onChanged: cubit.toggleNotifications,
          activeColor: Colors.white,
          activeTrackColor: AppColors.mainColor,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: AppColors.hintColor,
        ),
      ],
    );
  }

  Widget _buildLanguageSelector(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            Assets.icons.language.svg(
              colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
              width: 25.w,
              height: 25.h,
            ),
            SizedBox(width: 8.w),
            Text(
              "لغة التطبيق",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                color: AppColors.hintColor,
              ),
            ),
          ],
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {
            cubit.setLanguage(context);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 8.h),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.black, width: 1.2),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              state.language,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
