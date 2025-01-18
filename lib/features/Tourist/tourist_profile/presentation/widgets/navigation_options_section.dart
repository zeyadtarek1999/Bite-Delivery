import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';

class NavigationOptionsSection extends StatelessWidget {
  const NavigationOptionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          _buildOptionItem(
            context,
            title: "الدعم",
            leadingIcon: Assets.icons.support.svg(
              colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
              width: 25.w,
              height: 25.h,
            ),
            onTap: () {},
          ),
          _buildOptionItem(
            context,
            title: "الأسئلة الشائعة",
            leadingIcon: Assets.icons.faq.svg(
              colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
              width: 25.w,
              height: 25.h,
            ),
            onTap: () {},
          ),
          _buildOptionItem(
            context,
            title: "حول التطبيق",
            leadingIcon: Assets.icons.warn.svg(
              colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
              width: 25.w,
              height: 25.h,
            ),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildOptionItem(BuildContext context,
      {required String title, required Widget leadingIcon, required VoidCallback onTap}) {
    return ListTile(
      leading: leadingIcon,
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 14.sp,
          color: AppColors.hintColor,
        ),
      ),
      trailing: Assets.icons.arrowLeft.svg(),
      onTap: onTap,
    );
  }
}
