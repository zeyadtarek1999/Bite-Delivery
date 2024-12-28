import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/manager/home_tourist_cubit.dart';

class AnimatedDotConnection extends StatelessWidget {


  const AnimatedDotConnection({ super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeTouristCubit( ),
      child: BlocBuilder<HomeTouristCubit, HomeTouristState>(
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Column(
              children: List.generate(3, (index) {
                final isDotAnimated = state.isAnimatedList[index];
                final isLineAnimated = index < 3 - 1
                    ? state.isAnimatedList[index + 1]
                    : false;

                return Column(
                  children: [
                    // Dot Animation
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      height: isDotAnimated ? 8.r : 8.r,
                      width: isDotAnimated ? 8.r : 8.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDotAnimated
                            ? AppColors.mainColor
                            : AppColors.mainColor.withOpacity(0.4),
                      ),
                    ),
                    // Dotted Line Animation
                    if (index != 3 - 1)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        height: isLineAnimated ? 20.h : 0.h,
                        child: DottedLine(
                          direction: Axis.vertical,
                          dashLength: 4.0,
                          dashColor: isLineAnimated
                              ? AppColors.black
                              : AppColors.black.withOpacity(0.2),
                          lineLength: 20.h,
                        ),
                      ),
                  ],
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
