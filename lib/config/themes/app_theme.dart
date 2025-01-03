import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/gen/assets.gen.dart';
import '../../core/utils/app_colors.dart';
import '../../gen/fonts.gen.dart';

ThemeData appTheme() {
  return ThemeData(
    // Global Settings
    primaryColor: AppColors.mainColor,
    hintColor: AppColors.hintColor,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.bgColor,
    fontFamily: FontFamily.cairo,  // Use the global Cairo font family

    // Text Styles
    textTheme: TextTheme(
      // Display Text Styles
      displayLarge: TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: FontFamily.cairo,   
        color: AppColors.mainColor,
        fontSize: 30.sp,
      ),
      displayMedium: TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: FontFamily.cairo,   
        color: AppColors.mainColor,
        fontSize: 24.sp,
      ),
      displaySmall: TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: FontFamily.cairo,   
        color: AppColors.mainColor,
        fontSize: 18.sp,
      ),

      ///-----------------
      headlineLarge: TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: FontFamily.cairo,   
        color: AppColors.white,
        fontSize: 28.sp,
      ),
      headlineMedium: TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: FontFamily.cairo,   
        color: AppColors.white,
        fontSize: 22.sp,
      ),
      headlineSmall: TextStyle(
        fontWeight: FontWeight.normal,
        fontFamily: FontFamily.cairo,   
        color: AppColors.white,
        fontSize: 16.sp,
      ),

      ///-----------------
      titleSmall: TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: FontFamily.cairo,   
        color: AppColors.black,
        fontSize: 14.sp,
      ),
      titleMedium: TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: FontFamily.cairo,   
        color: AppColors.black,
        fontSize: 18.sp,
      ),
      titleLarge: TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: FontFamily.cairo,   
        color: AppColors.black,
        fontSize: 20.sp,
      ),

      ///-----------------
      bodySmall: TextStyle(
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.cairo,   
        color: AppColors.mainTextColor,
        fontSize: 13.sp,
      ),
      bodyMedium: TextStyle(
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.cairo,   
        color: AppColors.mainTextColor,
        fontSize: 16.sp,
      ),
      bodyLarge: TextStyle(
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.cairo,   
        color: AppColors.mainTextColor,
        fontSize: 18.sp,
      ),
    ),

    // Button Styles
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        backgroundColor:  WidgetStateProperty.all(AppColors.mainColor),
        shape:  WidgetStateProperty.all(RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        )),
        textStyle:  WidgetStateProperty.resolveWith(
              (states) => TextStyle(
            fontWeight: FontWeight.w500,
            fontFamily: FontFamily.cairo,   
            fontSize: 16.sp,
            color: AppColors.white,
          ),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor:  WidgetStateProperty.all(AppColors.mainColor),
        shape:  WidgetStateProperty.all(RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.r),
        )),
        textStyle:  WidgetStateProperty.resolveWith(
              (states) => TextStyle(
            fontWeight: FontWeight.w500,
            fontFamily: FontFamily.cairo,   
            fontSize: 16.sp,
            color: AppColors.white,
          ),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(Colors.transparent),
        shape:  WidgetStateProperty.all(RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.r),
        )),
        textStyle:  WidgetStateProperty.resolveWith(
              (states) => TextStyle(
            fontWeight: FontWeight.w500,
            fontFamily: FontFamily.cairo,   
            fontSize: 16.sp,
            color: AppColors.mainColor,
          ),
        ),
      ),
    ),
    // Scrollbar Theme
    scrollbarTheme: ScrollbarThemeData(trackVisibility: WidgetStatePropertyAll(true),
      thumbColor: MaterialStateProperty.all(AppColors.mainColor), // Thumb color
      trackColor: MaterialStateProperty.all(AppColors.black), // Track color
      trackBorderColor: MaterialStateProperty.all(Colors.transparent), // Track border
      radius: Radius.circular(8.r),thumbVisibility: WidgetStatePropertyAll(true),crossAxisMargin: -3,
      thickness: MaterialStateProperty.all(8.w), // Thumb width
     ),


    // Dialog Theme
    dialogTheme: DialogTheme(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20.r)),
      ),
    ),
  );
}
