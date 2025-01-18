import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class HeaderWidget extends StatelessWidget {
  final String name;
  final String address;

  const HeaderWidget({
    super.key,
    required this.name,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 50.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${LocaleKeys.welcome.tr()} $name',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.secTextColor,
                    ),
              ),
              SizedBox(height: 14.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Assets.icons.location.svg(),
                      SizedBox(width: 4.w),
                      Text(
                        address,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: AppColors.forthTextColor),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes. notificationScreen);

                        },
                        child: Assets.icons.notification.svg(
                          colorFilter: ColorFilter.mode(
                            AppColors.secTextColor,
                            BlendMode.srcIn,
                          ),
                          width: 30.w,
                          height: 30.h,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.touristProfileScreen,

                          );
                        },
                        child: Assets.icons.profile.svg(
                          colorFilter: ColorFilter.mode(
                            AppColors.secTextColor,
                            BlendMode.srcIn,
                          ),
                          width: 30.w,
                          height: 30.h,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15.h),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.searchScreenTourist);
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: AppColors.darkGrey,
                    borderRadius: BorderRadius.circular(18.r),
                  ),
                  child: Row(
                    children: [
                      Assets.icons.search.svg(width: 20.w, height: 20.h),
                      SizedBox(width: 10.w),
                      Text(
                        '',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
