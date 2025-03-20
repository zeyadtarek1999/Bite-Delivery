import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/core/validations/app_validation.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/manager/sign_up_tourist_cubit.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;
import 'package:satourz/shared_widgets/phone_input_field.dart';

class SignUpAddPhoneTourist extends StatelessWidget {
  const SignUpAddPhoneTourist({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocProvider(
      create: (context) => getIt<SignUpTouristCubit>(),
      child: BlocBuilder<SignUpTouristCubit, SignUpTouristState>(
        builder: (context, state) {
          final signUpCubit = context.read<SignUpTouristCubit>();

          return Scaffold(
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
                child: Form(
                  key: signUpCubit.formKey,
                  child: Column(
                    children: [
                      SizedBox(height: screenHeight * 0.1),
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
                      SizedBox(height: screenHeight * 0.03),
                      Text(
                        LocaleKeys.hello.tr(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      Text(
                        LocaleKeys.enter_phone_number.tr(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.1),
                      PhoneInputField(
                        controller: signUpCubit.phoneController,
                        hintText: LocaleKeys.enter_phone_number.tr(),
                        // validator: AppValidator.phoneValidation,
                        validator: null,
                        onChanged: (value) {
                           if (signUpCubit.formKey.currentState!.validate()) {
                            log('Phone Number: $value is valid');
                          } else {
                            log('Validation failed');
                          }
                        },
                      ),
                      SizedBox(height: screenHeight * 0.2),
                      CustomElevatedButtonWidget(
                        btnWidth: double.infinity,
                        btnHeight: 50.h,
                        text: LocaleKeys.confirm_number.tr(),
                        textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(

                            fontWeight: FontWeight.w700
                        ),
                        onPressed: () {
                          if (signUpCubit.formKey.currentState!.validate()) {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.signUpCheckPhoneOtpScreen,
                              arguments: {
                                'phoneNumber': signUpCubit.phoneController.text,
                              },
                            );
                          } else {
                            log('Validation failed');
                          }
                        },
                      ),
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
