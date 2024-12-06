import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/core/validations/app_validation.dart';
import 'package:satourz/features/Tourist/auth/sign_up/presentation/manager/sign_up_tourist_cubit.dart';
import 'dart:ui' as ui;
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
 import 'package:get_it/get_it.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/shared_widgets/phone_input_field.dart';

class SignUpAddPhoneTourist extends StatelessWidget {
  const SignUpAddPhoneTourist({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (_) => GetIt.instance<SignUpTouristCubit>(),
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
                PhoneInputField(controller: TextEditingController(),
                  hintText: 'Enter phone number',

                   onChanged: (value) {
                     print(value);
                  },
                ),
                CustomElevatedButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 50.h,
                  text: LocaleKeys.createAccount.tr(),
                  textStyle: Theme.of(context).textTheme.headlineSmall,
                  onPressed: () {
                    log('Sign Up button pressed');
                  },
                ),
                SizedBox(height: 50.h),

                SizedBox(height: 60.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
