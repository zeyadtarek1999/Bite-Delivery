import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/common/on_boarding/presentation/manager/on_boarding_cubit.dart';
import 'package:satourz/features/common/on_boarding/presentation/pages/screens/page1.dart';
import 'package:satourz/features/common/on_boarding/presentation/pages/screens/page2.dart';
import 'package:satourz/features/common/on_boarding/presentation/pages/screens/page3.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'dart:ui' as ui;

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  late PageController _pageController;
  int _pageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _pageIndex);
  }

  void _onPageChanged(int index) {
    setState(() {
      _pageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnBoardingCubit(),
      child: Directionality(
        textDirection: ui.TextDirection.ltr,
        child: Scaffold(
          backgroundColor: AppColors.bgColor,
          resizeToAvoidBottomInset: true,
          appBar: const CustomAppBar(
            showBackArrow: true,
            title: '',
            showLanguageButton: true,
            showTitle: false,
          ),
          body: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  children: const [
                    OnBoardingPage1(),
                    OnBoardingPage2(),
                    OnBoardingPage3(),
                  ],
                ),
              ),
              // Page indicator (dots)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 20.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 5.w),
                      height: 8.h,
                      width: _pageIndex == index ? 24.w : 8.w,
                      decoration: BoxDecoration(
                        color: _pageIndex == index
                            ? AppColors.mainColor
                            : AppColors.hintColor,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    );
                  }),
                ),
              ),
              if (_pageIndex != 2)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0.w),
                  child: CustomElevatedButtonWidget(
                    btnWidth: double.infinity,
                    btnHeight: 50.h,
                    text:  LocaleKeys.next.tr(),
                    textStyle: Theme.of(context).textTheme.headlineSmall,
                    onPressed: _pageIndex < 2
                        ? () {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease,
                            );
                          }
                        : () {},
                  ),
                ),
              if (_pageIndex == 2)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0.w),
                  child: CustomElevatedButtonWidget(
                    btnWidth: double.infinity,
                    btnHeight: 50.h,
                    text: LocaleKeys.next.tr(),
                    textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(

                        fontWeight: FontWeight.w700
                    ),                    onPressed: _pageIndex < 2
                        ? () {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease,
                            );
                          }
                        : () {
                            Navigator.pushReplacementNamed(
                                context, AppRoutes.welcomeScreenRoute);
                          },
                  ),
                ),
              SizedBox(
                height: 25.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
