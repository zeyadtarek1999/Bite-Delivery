import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/home_layout_tourist/presentation/manager/home_layout_cubit.dart';
import 'package:satourz/features/Tourist/home_layout_tourist/presentation/widgets/nav_item_widget.dart';
import 'package:satourz/features/guide/home_layout_guide/presentation/manager/home_layout_guide_cubit.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/injection_container.dart';

class HomeLayoutGuideScreen extends StatelessWidget {
  const HomeLayoutGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeLayoutGuideCubit, HomeLayoutGuideState>(
      builder: (context, state) {
        final cubit = getIt<HomeLayoutGuideCubit>();
        Color mainColor = AppColors.bgColor;

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: cubit.getCurrentPage(),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Container(
                    height: 70.h,
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    margin: EdgeInsets.only(bottom: 15.h),
                    decoration: BoxDecoration(
                      color: mainColor,
                      borderRadius: BorderRadius.circular(40.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        NavItemWidget(
                          icon: Assets.icons.home.path,
                          label: LocaleKeys.home.tr(),
                          isSelected: cubit.currentIndex == 0,
                          mainColor: AppColors.mainColor,
                          onTap: () => cubit.changePage(0),
                        ),
                        NavItemWidget(
                          icon: Assets.icons.note.path,
                          label: LocaleKeys.your_trips.tr(),
                          isSelected: cubit.currentIndex == 1,
                          mainColor: AppColors.mainColor,
                          onTap: () => cubit.changePage(1),
                        ),
                        NavItemWidget(
                          icon: Assets.icons.offer.path,
                          label: LocaleKeys.your_offers.tr(),
                          isSelected: cubit.currentIndex == 2,
                          mainColor: AppColors.mainColor,
                          onTap: () => cubit.changePage(2),
                        ),
                        NavItemWidget(
                          icon: Assets.icons.chat.path,
                          label: LocaleKeys.messages.tr(),
                          isSelected: cubit.currentIndex == 3,
                          mainColor: AppColors.mainColor,
                          onTap: () => cubit.changePage(3),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
