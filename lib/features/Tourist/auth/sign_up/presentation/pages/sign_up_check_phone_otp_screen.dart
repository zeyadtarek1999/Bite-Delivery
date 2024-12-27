import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/manager/sign_up_tourist_cubit.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;

import 'package:satourz/shared_widgets/custom_pin_code_field.dart';

import '../../../../../../injection_container.dart';  // Import the pin code widget

class SignUpCheckPhoneOtpScreen extends StatelessWidget {
  const SignUpCheckPhoneOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final phoneNumber = arguments?['phoneNumber'] ?? '';

    final signUpCubit = getIt<SignUpTouristCubit>();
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
      body: BlocProvider.value(
        value: signUpCubit,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0.w),
          child: SingleChildScrollView(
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
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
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
                  LocaleKeys.verification_code.tr(),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.white,
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                Text(
                  LocaleKeys.verification_code_sent.tr(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.white,
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                Text(
                  phoneNumber,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.white,
                  ),
                ),
                SizedBox(height: screenHeight * 0.1),

                 Directionality(
                  textDirection: ui.TextDirection.ltr,
                  child: CustomPinCodeField(
                    controller: signUpCubit.otpController,
                    onChanged: (value) {
                      log('OTP Value: $value');
                    },
                    onCompleted: (value) {
                      log('OTP Completed: $value');
                     },
                  ),
                ),

                SizedBox(height: screenHeight * 0.2),
                CustomElevatedButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 50.h,
                  text: LocaleKeys.confirm.tr(),
                  textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(

                    fontWeight: FontWeight.w700
                  ),
                  onPressed: () {
                    log('Sign Up button pressed');
                    Navigator.pushNamed(
                      context,
                      AppRoutes.successScreen,
                      arguments: {
                        'message': LocaleKeys.registrationSuccess.tr(),
                        'route': AppRoutes.homeLayoutTourist,
                      },
                    );
                  },
                )
                  ],
            ),
          ),
        ),
      ),
    );
  }
}
