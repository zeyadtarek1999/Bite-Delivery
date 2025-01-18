import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/manager/profile_tourist_cubit.dart';

class ProfileInfoSection extends StatelessWidget {
  final ProfileTouristLoaded state;

  const ProfileInfoSection({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
      ),
      padding: EdgeInsets.all(16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoRow(
                  icon: Assets.icons.profile,
                  text: state.name,
                  context: context,
                ),
                _buildInfoRow(
                  icon: Assets.icons.email,
                  text: state.email,
                  context: context,
                ),
                _buildInfoRow(
                  icon: Assets.icons.phone,
                  text: state.phoneNumber,
                  context: context,
                ),
                _buildInfoRow(
                  icon: Assets.icons.lock,
                  text: "**********",
                  context: context,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.editProfileScreen,

              );            },
            icon: Assets.icons.edit.svg(width: 25.w, height: 25.h),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required SvgGenImage icon,
    required String text,
    required BuildContext context,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          icon.svg(
            colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
            width: 25.w,
            height: 25.h,
          ),
          SizedBox(width: 8.w),
          Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14.sp,
              color: AppColors.hintColor,
            ),
          ),
        ],
      ),
    );
  }
}
