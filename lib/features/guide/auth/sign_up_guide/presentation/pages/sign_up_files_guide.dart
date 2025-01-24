import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/manager/sign_up_guide_cubit.dart';
import 'dart:ui' as ui;

import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

import '../../../../../../config/routes/app_routes.dart';
import '../../../../../../shared_widgets/buttons/elevated_btn_widget.dart';

class SignUpFilesGuide extends StatelessWidget {
  const SignUpFilesGuide({super.key});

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
      body: BlocConsumer<SignUpGuideCubit, SignUpGuideState>(
        listener: (context, state) {},
        builder: (context, state) {
          final cubit = context.read<SignUpGuideCubit>();

          final allFilesValid = state is SignUpGuideFilesValidated && state.isValid;

          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 40.h),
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
                      SizedBox(height: 40.h),
                      _buildUploadCard(
                        context: context,
                        title: LocaleKeys.uploadTourismLicense.tr(),
                        description: LocaleKeys.tourismLicenseDescription.tr(),
                        onTap: () => cubit
                            .pickTourismLicense(),
                        isValid: cubit
                            .validateTourismLicense(),
                      ),
                      SizedBox(height: 20.h),
                      _buildUploadCard(
                        context: context,
                        title: LocaleKeys.uploadDrivingLicense.tr(),
                        description: LocaleKeys.drivingLicenseDescription.tr(),
                        onTap: () =>cubit
                            .pickDrivingLicense(),
                        isValid: cubit
                            .validateDrivingLicense(),
                      ),
                      SizedBox(height: 20.h),
                      _buildUploadCard(
                        context: context,
                        title: LocaleKeys.uploadPersonalPhoto.tr(),
                        description: LocaleKeys.personalPhotoDescription.tr(),
                        onTap: () => cubit
                            .pickPersonalPhoto(),
                        isValid: cubit
                            .validatePersonalPhoto(),
                      ),
                      SizedBox(height: 30.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.0.w),
                        child: Column(
                          children: [
                            CustomElevatedButtonWidget(
                              btnWidth: double.infinity,
                              btnHeight: 50.h,
                              text: LocaleKeys.next.tr(),
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                              onPressed: allFilesValid
                                  ? () {
                                Navigator.pushNamed(
                                    context, AppRoutes.signUpAddPhoneGuide);
                              }
                                  : () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                allFilesValid ==true ? AppColors.mainColor : AppColors.lightMainColor,
                              ),
                            ),


                            SizedBox(height: 20.h),
                            CustomElevatedButtonWidget(
                              btnWidth: double.infinity,
                              btnHeight: 50.h,
                              text: LocaleKeys.skip.tr(),
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.mainColor,
                                  ),
                              onPressed: () {
                                final cubit = context.read<SignUpGuideCubit>();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 15.h),
                      Text(
                        LocaleKeys.skipWarning.tr(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                            color: AppColors.red),
                      ),
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildUploadCard({
    required String title,
    required String description,
    required BuildContext context,
    required VoidCallback onTap,
    required bool isValid,
  }) {
    return Container(
      padding: EdgeInsets.all(16.0.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColors.brown,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 13.sp,
                            color: AppColors.white,
                          ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Assets.icons.attachment.svg(),
                ],
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 11.sp,
                  color: isValid ? AppColors.green : AppColors.white,
                ),
          ),
        ],
      ),
    );
  }
}
