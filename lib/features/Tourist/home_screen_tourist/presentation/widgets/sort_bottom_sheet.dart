import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/generated/locale_keys.g.dart'; // Import locale keys

class SortBottomSheet extends StatelessWidget {
  final ValueNotifier<String> selectedOption;
  final VoidCallback onApply;

  const SortBottomSheet({
    super.key,
    required this.selectedOption,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                LocaleKeys.sort_by.tr(), 
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.black,
                ),
              ),
            ),
            Divider(color: AppColors.lineColor),
            SizedBox(height: 16.h),
            RadioListTile(
              value: 'low_to_high',
              groupValue: selectedOption.value,
              onChanged: (value) {
                selectedOption.value = value!;
              },
              activeColor: AppColors.mainColor,
              title: Text(
                LocaleKeys.low_price.tr(), 
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.black,
                ),
              ),
            ),
            RadioListTile(
              value: 'high_to_low',
              groupValue: selectedOption.value,
              onChanged: (value) {
                selectedOption.value = value!;
              },
              activeColor: AppColors.mainColor,
              title: Text(
                LocaleKeys.high_price.tr(), 
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.black,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onApply,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mainColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: Text(
                    LocaleKeys.apply.tr(), 
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Usage Example:
void showSortBottomSheet(BuildContext context) {
  final selectedOption = ValueNotifier<String>('low_to_high');

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
    ),
    builder: (context) {
      return SortBottomSheet(
        selectedOption: selectedOption,
        onApply: () {
          print('Selected Option: ${selectedOption.value}');
          Navigator.of(context).pop();
        },
      );
    },
  );
}
