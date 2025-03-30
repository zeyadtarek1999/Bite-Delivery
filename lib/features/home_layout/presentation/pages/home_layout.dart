import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:bakeDelivary/features/home_layout/presentation/manager/home_layout_cubit.dart';
import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:bakeDelivary/gen/fonts.gen.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:bakeDelivary/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => getIt<HomeLayoutCubit>(),
      child: BlocBuilder<HomeLayoutCubit, HomeLayoutState>(
        builder: (BuildContext context, HomeLayoutState state) {
          final HomeLayoutCubit cubit = context.read<HomeLayoutCubit>();

          return Scaffold(
            backgroundColor: AppColors.white,
            body: cubit.screens[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              backgroundColor: AppColors.white,
              currentIndex: cubit.currentIndex,
              onTap: (int index) => cubit.changeTab(index),
              selectedItemColor: AppColors.mainColor,
              unselectedItemColor: AppColors.mainTextColor,
              showUnselectedLabels: true,
              type: BottomNavigationBarType.fixed,
              selectedLabelStyle: TextStyle(
                fontFamily: FontFamily.alexandria,
                fontSize: 12.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mainColor,
              ),
              unselectedLabelStyle: TextStyle(
                fontFamily: FontFamily.alexandria,
                fontSize: 12.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mainTextColor,
              ),
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: _buildNavIcon(
                      Assets.icons.ordersIcon.svg(), cubit.currentIndex == 0),
                  label: LocaleKeys.orders.tr(),
                ),
                BottomNavigationBarItem(
                  icon: _buildNavIcon(
                      Assets.icons.myOrdersIcon.svg(), cubit.currentIndex == 1),
                  label: LocaleKeys.myOrders.tr(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildNavIcon(Widget icon, bool isActive) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        isActive ? AppColors.mainColor : AppColors.mainTextColor,
        BlendMode.srcIn,
      ),
      child: icon,
    );
  }
}
