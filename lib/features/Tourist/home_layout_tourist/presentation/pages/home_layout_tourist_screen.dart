import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/features/Tourist/home_layout_tourist/presentation/manager/home_layout_cubit.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/injection_container.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeLayoutTourist extends StatelessWidget {
  const HomeLayoutTourist({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeLayoutCubit>(),
      child: BlocBuilder<HomeLayoutCubit, HomeLayoutState>(
        builder: (context, state) {
          final cubit = context.read<HomeLayoutCubit>();

          return Scaffold(
            body: Column(
              children: [
                Expanded(
                  child: cubit.getCurrentPage(),
                ),
                SafeArea(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Container(
                        height: 70.h,
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        margin: EdgeInsets.only(bottom: 15.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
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
                            _buildNavItem(
                              icon: Assets.icons.home.path,
                              label: 'Home',
                              isSelected: cubit.currentIndex == 0,
                              onTap: () => cubit.changePage(0),
                            ),
                            _buildNavItem(
                              icon: Assets.icons.map.path,
                              label: 'Favorites',
                              isSelected: cubit.currentIndex == 1,
                              onTap: () => cubit.changePage(1),
                            ),
                            _buildNavItem(
                              icon: Assets.icons.note.path,
                              label: 'Search',
                              isSelected: cubit.currentIndex == 2,
                              onTap: () => cubit.changePage(2),
                            ),
                            _buildNavItem(
                              icon: Assets.icons.chat.path,
                              label: 'Profile',
                              isSelected: cubit.currentIndex == 3,
                              onTap: () => cubit.changePage(3),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  _buildNavItem({
    required String icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    Color mainColor = Colors.blue;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(vertical: 7.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 200),
              scale: isSelected ? 1.2 : 1.0,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: SvgPicture.asset(
                  icon,
                  key: ValueKey<bool>(isSelected),
                  height: 24.sp,
                  width: 24.sp,
                  colorFilter: ColorFilter.mode(
                    isSelected ? mainColor : Colors.grey,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(height: 5.h),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: isSelected ? mainColor : Colors.grey,
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
