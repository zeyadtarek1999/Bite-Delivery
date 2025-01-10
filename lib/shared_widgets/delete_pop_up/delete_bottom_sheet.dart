import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:easy_localization/easy_localization.dart';

void showDeleteConfirmationBottomSheet({
  required BuildContext context,
  required String confirmationMessage,
  required VoidCallback onDelete,
}) {
  showModalBottomSheet(
    context: context,backgroundColor: AppColors.white,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(16.r),
      ),
    ),
    builder: (context) {
      final theme = Theme.of(context);

      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Confirmation Message
            Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: Text(
                confirmationMessage,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 16.h),
            // Buttons
            Row(
              children: [
                // Cancel Button
                Expanded(
                  child: CustomElevatedButtonWidget(
                    btnWidth: double.infinity,
                    btnHeight: 45.h,
                    text: LocaleKeys.cancel.tr(),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: AppColors.mainColor, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    textStyle: theme.textTheme.labelLarge?.copyWith(
                      color: AppColors.mainColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                // Delete Button
                Expanded(
                  child: CustomElevatedButtonWidget(
                    btnWidth: double.infinity,
                    btnHeight: 45.h,
                    text: LocaleKeys.delete.tr(),
                    onPressed: onDelete,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.mainColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    textStyle: theme.textTheme.labelLarge?.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
          ],
        ),
      );
    },
  );
}
