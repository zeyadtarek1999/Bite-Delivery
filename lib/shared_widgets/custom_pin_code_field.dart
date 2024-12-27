import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:satourz/core/utils/app_colors.dart';

class CustomPinCodeField extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;
  final Function(String)? onCompleted;

  const CustomPinCodeField({
    super.key,
    required this.controller,
    required this.onChanged,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      length: 4,
      controller: controller,
      obscureText: false,
      animationType: AnimationType.none,
      autoFocus: true,
      keyboardType: TextInputType.number,
      cursorColor: Colors.white,
      showCursor: true,
      enableActiveFill: true,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(20.r),
        fieldHeight: 44.h,
        fieldWidth: 74.w,
        activeFillColor: AppColors.brown,
        inactiveFillColor: AppColors.brown,
        selectedFillColor: AppColors.brown,
        activeColor: Colors.transparent,
        inactiveColor: Colors.transparent,
        selectedColor: Colors.transparent,
        borderWidth: 0,
      ),
      textStyle: Theme.of(context).textTheme.headlineSmall,


      onChanged: onChanged,
      onCompleted: onCompleted,
      boxShadows: [
        BoxShadow(
          color: Colors.black.withOpacity(0.25),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
      animationDuration: const Duration(milliseconds: 300),
      autoDismissKeyboard: true,
    );
  }
}
