import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bakeDelivary/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';

class EmptyStateWidget extends StatelessWidget {

  final VoidCallback onButtonPressed;

  const EmptyStateWidget({
    Key? key,

    required this.onButtonPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// Image
      Assets.images.emptyCart.image(),
        /// Title
        Text(
          LocaleKeys.emptyCartTitle.tr(),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10.h),

        /// Subtitle
        Text(
          LocaleKeys.emptyCartSubtitle.tr(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 14.sp,
            color: Colors.grey,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 20.h),

        /// Action Button
        CustomElevatedButtonWidget(
          btnWidth: 180.w,
          btnHeight: 45.h,
          text: LocaleKeys.goToProducts.tr(),
          onPressed: onButtonPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.mainColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
          ),
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
          ),
        ),
      ],
    );
  }
}
