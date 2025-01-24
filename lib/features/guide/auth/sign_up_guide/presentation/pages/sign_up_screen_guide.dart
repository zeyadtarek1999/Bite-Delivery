import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/core/validations/app_validation.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/manager/sign_up_guide_cubit.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/widgets/city_drop_down_widget.dart';
import 'dart:ui' as ui;
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
 import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'package:satourz/shared_widgets/custom_text_form_field.dart';
import 'package:easy_localization/easy_localization.dart';

class SignUpScreenGuide extends StatelessWidget {
  const SignUpScreenGuide({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      resizeToAvoidBottomInset: true,
      appBar: const CustomAppBar(
        showBackArrow: true,
        title: '',
        showLanguageButton: true,
        showTitle: false,
      ),
      body: Form(key:  context.read<SignUpGuideCubit>().formKey,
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
                SizedBox(height: 100.h),
                CustomTextFormFieldWidget(
                  hint: LocaleKeys.idNameHint.tr(),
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
                  CityDropdown(
                  hintText: LocaleKeys.selectCity.tr(),
                ),
                SizedBox(height: 20.h),
                BlocBuilder<SignUpGuideCubit, SignUpGuideState>(
                  builder: (context, state) {
                    return CustomTextFormFieldWidget(
                      hint: LocaleKeys.enterYourPassword.tr(),
                      obscureText: !context.read<SignUpGuideCubit>().isPasswordVisible,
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
                          context.read<SignUpGuideCubit>().isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: AppColors.lineColor,
                        ),
                        onPressed: () {
                          context.read<SignUpGuideCubit>().togglePasswordVisibility();
                        },
                      ),
                      onChange: (text) {
                        log('Password: $text');
                        context.read<SignUpGuideCubit>().passwordController.text = text;
                        context.read<SignUpGuideCubit>().validatePassword(text);
                      },
                    );
                  },
                ),
                SizedBox(height: 20.h),
                BlocBuilder<SignUpGuideCubit, SignUpGuideState>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextFormFieldWidget(
                          hint: LocaleKeys.enterYourConfirmPassword.tr(),
                          obscureText: !context.read<SignUpGuideCubit>().isConfirmPasswordVisible,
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
                              context.read<SignUpGuideCubit>().isConfirmPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColors.lineColor,
                            ),
                            onPressed: () {
                              context.read<SignUpGuideCubit>().toggleConfirmPasswordVisibility();
                            },
                          ),
                          onChange: (text) {
                            log('Confirm Password: $text');
                            context.read<SignUpGuideCubit>().confirmPasswordController.text = text;
                            context.read<SignUpGuideCubit>().validatePasswordMatch();
                          },
                        ),
                        if (!context.read<SignUpGuideCubit>().arePasswordsMatching)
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
                BlocBuilder<SignUpGuideCubit, SignUpGuideState>(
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
                                color: state is SignUpGuidePasswordValidated && state.isLengthValid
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
                                color: state is SignUpGuidePasswordValidated && state.isUpperCaseValid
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
                                color: state is SignUpGuidePasswordValidated && state.isNumberValid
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
                CustomElevatedButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 50.h,
                  text: LocaleKeys.next.tr(),
                  textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700),
                  onPressed: () {
                    final cubit = context.read<SignUpGuideCubit>();
                    if (cubit.validateAllFields()) {
                      Navigator.pushNamed(context, AppRoutes.signUpFilesGuide);
                    } else {
                      log('Validation failed: Please check the input fields.');
                      String validationMessage = '';

                      if (!cubit.isPasswordValid) {
                        validationMessage +=
                        '${LocaleKeys.passwordRequirementsNotMet.tr()}\n';
                      }
                      if (!cubit.arePasswordsMatching) {
                        validationMessage += '${LocaleKeys.passwordsDoNotMatch.tr()}\n';
                      }
                      if (!cubit.validateForm()) {
                        validationMessage += LocaleKeys.fillRequiredFields.tr();
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                LocaleKeys.validationFailed.tr(),
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 8.h),
                              Text(validationMessage),
                            ],
                          ),
                          backgroundColor: AppColors.red,
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 5),
                          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                      );
                    }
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
                        Navigator.pushNamed(context, AppRoutes.signInScreenGuide);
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
