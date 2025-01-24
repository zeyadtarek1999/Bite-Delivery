import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/core/validations/app_validation.dart';
 import 'package:satourz/features/guide/auth/sign_in_guide/presentation/manager/sign_in_cubit_guide.dart';
 import 'dart:ui' as ui;
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'package:satourz/shared_widgets/custom_text_form_field.dart';
 import 'package:easy_localization/easy_localization.dart';

class SignInScreenGuide extends StatelessWidget {
  const SignInScreenGuide({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      resizeToAvoidBottomInset: true,
      appBar: const CustomAppBar(
        showBackArrow: true,
        title: '',
        showLanguageButton: true,
        showTitle: false,
      ),
      body: BlocProvider(
  create: (context) => getIt<SignInGuideCubit>(),
  child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.0.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 55.h),
              Directionality(
                textDirection: ui.TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.icons.logo.image(),
                    SizedBox(width: 16.w),
                    Text(
                      'Sartourz',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                        color: AppColors.white,
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 100.h),
              CustomTextFormFieldWidget(
                hint: LocaleKeys.username.tr(),
                textInputType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return LocaleKeys.enterYourUsername.tr();
                  }
                  return null;
                },
                withBorders: true,
                fillColor: AppColors.brown,
                hintColor: AppColors.lineColor,
                textColor: AppColors.white,
                onChange: (text) {
                  log('Username: $text');
                },
              ),
              SizedBox(height: 20.h),
              BlocBuilder<SignInGuideCubit, SignInGuideState>(
                builder: (context, state) {
                  return CustomTextFormFieldWidget(
                    hint: LocaleKeys.password.tr(),
                    obscureText:
                    !context.read<SignInGuideCubit>().isPasswordVisible,
                    textInputType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      return AppValidator.passwordValidation(value);
                    },
                    withBorders: true,
                    fillColor: AppColors.brown,
                    hintColor: AppColors.lineColor,
                    textColor: AppColors.white,
                    suffixIcon: IconButton(
                      icon: Icon(
                        context.read<SignInGuideCubit>().isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: AppColors.lineColor,
                      ),
                      onPressed: () {
                        context.read<SignInGuideCubit>().togglePasswordVisibility();
                      },
                    ),
                    onChange: (text) {
                      log('Password: $text');
                      context.read<SignInGuideCubit>().validatePassword(text);
                    },
                  );
                },
              ),
              SizedBox(height: 12.h),
               Align(
                alignment: EasyLocalization.of(context)!.locale.languageCode == 'ar'
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    LocaleKeys.forgotPassword.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.mainColor),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.2),
              CustomElevatedButtonWidget(
                btnWidth: double.infinity,
                btnHeight: 50.h,
                text: LocaleKeys.login.tr(),
                textStyle: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.homeLayoutGuideScreen,
                        (Route<dynamic> route) => false,
                  );
                },
              ),
              SizedBox(height: 50.h),

                ],
              ),

          ),
        ),
),

    );
  }
}
