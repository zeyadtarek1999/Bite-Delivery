import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';

class CreateTripButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;

  const CreateTripButtonWidget({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,


      ),
      padding: EdgeInsets.symmetric(vertical :40.h ,horizontal: 20.w),
      child: CustomElevatedButtonWidget(
        btnWidth: double.infinity,
        btnHeight: 50.h,
        text:  LocaleKeys.create_trip.tr(),
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.mainColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
