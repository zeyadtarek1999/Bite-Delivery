import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/core/validations/app_validation.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/manager/sign_up_tourist_cubit.dart';
import 'dart:ui' as ui;
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'package:satourz/shared_widgets/custom_text_form_field.dart';
import 'package:get_it/get_it.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../../shared_widgets/custom_toggle_widget.dart';

class SignUpScreenTourist extends StatelessWidget {
  const SignUpScreenTourist({super.key});

  @override
  Widget build(BuildContext context) {
    getIt<SignUpTouristCubit>().validatePassword('');

    return BlocProvider(
      create: (_) => getIt<SignUpTouristCubit>(),
      child: Scaffold(
        backgroundColor: AppColors.bgColor,
        resizeToAvoidBottomInset: true,
        appBar: const CustomAppBar(
          showBackArrow: true,
          title: '',
          showLanguageButton: true,
          showTitle: false,
        ),
        body: Padding(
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
                  hint: LocaleKeys.firstName.tr(),
                  textInputType: TextInputType.text,
                  controller: getIt<SignUpTouristCubit>().firstNameController,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return LocaleKeys.enterYourFirstName.tr();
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

                CustomTextFormFieldWidget(
                  hint: LocaleKeys.lastName.tr(),
                  textInputType: TextInputType.text,
                  controller: getIt<SignUpTouristCubit>().lastNameController,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return LocaleKeys.enterYourLastName.tr();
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
                BlocBuilder<SignUpTouristCubit, SignUpTouristState>(
                  builder: (context, state) {
                    return CustomTextFormFieldWidget(
                      hint: LocaleKeys.enterYourPassword.tr(),
                      obscureText: !getIt<SignUpTouristCubit>().isPasswordVisible,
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
                          getIt<SignUpTouristCubit>().isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: AppColors.lineColor,
                        ),
                        onPressed: () {
                          getIt<SignUpTouristCubit>().togglePasswordVisibility();
                        },
                      ),
                      onChange: (text) {
                        log('Password: $text');
                        getIt<SignUpTouristCubit>().passwordController.text = text;
                        getIt<SignUpTouristCubit>().validatePassword(text);
                      },
                    );
                  },
                ),
                SizedBox(height: 20.h),
                BlocBuilder<SignUpTouristCubit, SignUpTouristState>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextFormFieldWidget(
                          hint: LocaleKeys.enterYourConfirmPassword.tr(),
                          obscureText: !getIt<SignUpTouristCubit>().isConfirmPasswordVisible,
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return LocaleKeys.enterYourConfirmPassword.tr();
                            }
                            return null;
                          },
                          withBorders: true,
                          fillColor: AppColors.brown,
                          hintColor: AppColors.lineColor,
                          textColor: AppColors.white,
                          suffixIcon: IconButton(
                            icon: Icon(
                              getIt<SignUpTouristCubit>().isConfirmPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColors.lineColor,
                            ),
                            onPressed: () {
                              getIt<SignUpTouristCubit>().toggleConfirmPasswordVisibility();
                            },
                          ),
                          onChange: (text) {
                            log('Confirm Password: $text');
                            getIt<SignUpTouristCubit>().confirmPasswordController.text = text;
                            getIt<SignUpTouristCubit>().validatePasswordMatch();
                          },
                        ),
                        if (!getIt<SignUpTouristCubit>().arePasswordsMatching)
                          Padding(
                            padding: EdgeInsets.only(top: 8.h),
                            child: Text(
                              LocaleKeys.passwordsDoNotMatch.tr(),
                              style: TextStyle(
                                color: AppColors.red,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 30.h),
                BlocBuilder<SignUpTouristCubit, SignUpTouristState>(
                  builder: (context, state) {
                    return Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.0.h),
                            child: Text(
                              LocaleKeys.passwordAtLeast8.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                color: state is SignUpTouristPasswordValidated && state.isLengthValid
                                    ? AppColors.green
                                    : AppColors.white,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.0.h),
                            child: Text(
                              LocaleKeys.passwordMustHaveUpperCase.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                color: state is SignUpTouristPasswordValidated && state.isUpperCaseValid
                                    ? AppColors.green
                                    : AppColors.white,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.0.h),
                            child: Text(
                              LocaleKeys.passwordMustHaveNumber.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                color: state is SignUpTouristPasswordValidated && state.isNumberValid
                                    ? AppColors.green
                                    : AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.rememberMe.tr(),
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                        color: AppColors.white,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    BlocBuilder<SignUpTouristCubit, SignUpTouristState>(
                      builder: (context, state) {
                        return CustomToggleSwitch(
                          value: getIt<SignUpTouristCubit>().rememberMe,
                          onChanged: (newValue) {
                            getIt<SignUpTouristCubit>().toggleRememberMe(newValue);
                            log('Toggle switched: $newValue');
                          },
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(height: 30.h),
                CustomElevatedButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 50.h,
                  text: LocaleKeys.createAccount.tr(),
                  textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700
                  ),
                  onPressed: () {
                     getIt<SignUpTouristCubit>().signUp();
                  },
                ),
                SizedBox(height: 50.h),
                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    Text(
                      LocaleKeys.haveAccount.tr(),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    SizedBox(width: 8.0.w),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.signInScreenTourist);
                      },
                      child: Text(
                        LocaleKeys.signUp.tr(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.mainColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 60.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
