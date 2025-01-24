import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';

import 'package:satourz/core/utils/app_colors.dart';

import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'dart:ui' as ui;

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.bgColor,
        resizeToAvoidBottomInset: true,
        appBar: const CustomAppBar(
          showBackArrow: false,
          title: '',
          showLanguageButton: true,
          showTitle: false,
        ),
        body: Column(
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.icons.logo.image(),
                  SizedBox(width: 16.w),
                  Text(
                    'Sartourz',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.white,
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w400),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            // Page indicator (dots)

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0.w),
              child: CustomElevatedButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 50.h,
                  text: LocaleKeys.login_as_tourist.tr(),
                  textStyle: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                  onPressed: () {
                    Navigator.pushNamed(
                        context, AppRoutes.signUpScreenTouristRoute);
                  }),
            ),

            SizedBox(
              height: 25.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0.w),
              child: CustomElevatedButtonWidget(
                btnWidth: double.infinity,
                btnHeight: 50.h,
                text: LocaleKeys.login_as_guide.tr(),
                textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.mainColor,
                    ),
                onPressed: () { Navigator.pushNamed(
                    context, AppRoutes.signUpScreenGuide);},
                style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(AppColors.white)),
              ),
            ),
            SizedBox(
              height: 25.h,
            )
          ],
        ),
      ),
    );
  }
}
