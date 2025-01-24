// splash_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
 import 'package:satourz/features/common/splash_screen/domain/use_cases/splash_uc.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'dart:ui' as ui;

import '../../../../../injection_container.dart';
import '../manager/splash_screen_cubit.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {

        return getIt<SplashScreenCubit>()..checkForInitialData();
      },
      child: BlocListener<SplashScreenCubit, SplashScreenState>(
        listener: (context, state) {
          if (state is SplashScreenFailure) {
            //  ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(content: Text(state.message)),
            // );
          } else if (state is SplashScreenSuccess) {
            Navigator.pushReplacementNamed(context, AppRoutes.onBoardingScreenRoute);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.bgColor,
          body: Center(
            child: BlocBuilder<SplashScreenCubit, SplashScreenState>(
              builder: (context, state) {
                if (state is SplashScreenLoading) {
                  return  Directionality(
                    textDirection: ui.TextDirection.ltr,
                    child: Row(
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
                  );
                }
                return   Directionality(
                  textDirection: ui.TextDirection.ltr,
                  child: Row(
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
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
