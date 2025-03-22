import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/core/validations/app_validation.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/manager/sign_up_tourist_cubit.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/widgets/password_validations_widgets.dart';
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
    final cubit = getIt<SignUpTouristCubit>();
    return BlocProvider(
      create: (_) => getIt<SignUpTouristCubit>(),
      child: BlocConsumer<SignUpTouristCubit, SignUpTouristState>(
        listener: (context, state) {
          // You can handle error messages or other side effects here
        },
        builder: (context, state) {
          return Form(
            key: cubit.formKey,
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
                              'Satourz',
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
                      SizedBox(height: 90.h),
                      // First Name Field
                      CustomTextFormFieldWidget(
                        hint: LocaleKeys.firstName.tr(),
                        textInputType: TextInputType.text,
                        controller: cubit.firstNameController,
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
                          log('First Name: $text');
                          // Trigger validation for first name field
                          cubit.validateForm(); // Revalidate the form on change
                        },
                      ),
                      SizedBox(height: 20.h),
                      // Last Name Field
                      CustomTextFormFieldWidget(
                        hint: LocaleKeys.lastName.tr(),
                        textInputType: TextInputType.text,
                        controller: cubit.lastNameController,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            log('Last Nameisn : $value');

                            return LocaleKeys.enterYourLastName.tr();
                          }
                          return null;
                        },
                        withBorders: true,
                        fillColor: AppColors.brown,
                        hintColor: AppColors.lineColor,
                        textColor: AppColors.white,
                        onChange: (text) {
                          log('Last Name: $text');
                          // Trigger validation for last name field
                          cubit.validateForm(); // Revalidate the form on change
                        },
                      ),
                      SizedBox(height: 20.h),
                      // Password Field
                      CustomTextFormFieldWidget(
                        hint: LocaleKeys.enterYourPassword.tr(),
                        controller: cubit.passwordController,
                        obscureText: !state.isPasswordVisible,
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
                            state.isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: AppColors.lineColor,
                          ),
                          onPressed: () {
                            context.read<SignUpTouristCubit>().togglePasswordVisibility();
                          },
                        ),
                        onChange: (text) {
                          log('Password: $text');
                          // Validate password immediately on change
                          cubit.validatePassword(text);                        cubit.validateForm();

                        },
                      ),
                      SizedBox(height: 20.h),
                      // Confirm Password Field
                      CustomTextFormFieldWidget(
                        hint: LocaleKeys.enterYourConfirmPassword.tr(),
                        controller: cubit.confirmPasswordController,
                        obscureText: !state.isConfirmPasswordVisible,
                        textInputType: TextInputType.text,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                           log('Confirm Password: $value');

                           if (value == null || value.isEmpty) {
                            log('Confirm password is empty');
                            return LocaleKeys.enterYourConfirmPassword.tr();
                          }

                           if (value.trim() != cubit.passwordController.text.trim()) {
                            log('Confirm password does not match password');
                            log('Password: ${cubit.passwordController.text}');
                            return LocaleKeys.passwordsDoNotMatch.tr();
                          }

                           log('Confirm password is valid and matches the password');
                          return null;
                        },
                        withBorders: true,
                        fillColor: AppColors.brown,
                        hintColor: AppColors.lineColor,
                        textColor: AppColors.white,
                        suffixIcon: IconButton(
                          icon: Icon(
                            state.isConfirmPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: AppColors.lineColor,
                          ),
                          onPressed: () {
                            context.read<SignUpTouristCubit>().toggleConfirmPasswordVisibility();

                          },
                        ),
                        onChange: (text) {
                          // Log the text entered by the user in real-time
                          log('Confirm Password Changed: $text');

                          // Validate password match immediately on change
                          cubit.validatePasswordMatch(); cubit.validateForm();
                        },
                      ),
                      SizedBox(height: 30.h),
                      // Password Validation Hints
                      PasswordValidationHints(
                        isPasswordValidLength: state.isPasswordValidLength,
                        isPasswordValidUpperCase: state.isPasswordValidUpperCase,
                        isPasswordValidNumber: state.isPasswordValidNumber,
                      ),
                      SizedBox(height: 30.h),
                      // Remember Me Toggle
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
                                value: state.rememberMe,
                                onChanged: (newValue) {
                                  context.read<SignUpTouristCubit>().toggleRememberMe(newValue);
                                  log('Toggle switched: $newValue');
                                },
                              );
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 30.h),
                      // Sign Up Button
                      state.isLoading == true
                          ? const Center(child: CircularProgressIndicator())
                          : CustomElevatedButtonWidget(
                        btnWidth: double.infinity,
                        btnHeight: 50.h,
                        text: LocaleKeys.createAccount.tr(),
                        textStyle: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                        onPressed: () {
                          context.read<SignUpTouristCubit>().signUp(context);
                        },
                      ),
                      SizedBox(height: 50.h),
                      // Already Have Account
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
        },
      ),
    );
  }
}
