import 'package:bakeDelivary/config/routes/app_routes.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:bakeDelivary/features/auth/sign_in/presentation/pages/sign_in_screen.dart';
import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignInTypeScreen extends StatelessWidget {
  const SignInTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Container(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Text(
            LocaleKeys.signInTitle.tr(),
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 24.sp,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            textAlign: TextAlign.center,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          children: [
            SignInOptionButton(
              text: LocaleKeys.branchManager.tr(),
              onPressed: () {
                // Push to SignInScreen and pass the signInType as parameter
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SignInScreen(signInType: LocaleKeys.branchManager.tr()),
                  ),
                );
              },
            ),
            SizedBox(height: 16.h),
            SignInOptionButton(
              text: LocaleKeys.delivery.tr(),
              onPressed: () {
                // Push to SignInScreen and pass the signInType as parameter
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SignInScreen(signInType: LocaleKeys.delivery.tr()),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


class SignInOptionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const SignInOptionButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(

      onTap: onPressed,
      child: Container(
        height: 90.h,
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 16.w),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.mainTextColor ,width: 1), // Border color
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.mainTextColor,
              ),
            ),
            EasyLocalization.of(context)!.locale.languageCode == 'ar' ?     Assets.icons.arrowFront.svg(color: AppColors.mainTextColor,
              width: 13.w,
              height: 13.w,
            ) :        Assets.icons.backIcon.svg(
              width: 13.w,
              height: 13.w,color: AppColors.mainTextColor
            ),
          ],
        ),
      ),
    );
  }
}