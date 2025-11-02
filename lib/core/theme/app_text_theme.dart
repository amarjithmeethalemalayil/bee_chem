import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextTheme {
  static TextTheme get textTheme {
    return TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 34.sp,
        fontWeight: FontWeight.w900,
        color: AppColors.appTextColor,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 26.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.appTextColor,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.appTextColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.appTextColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14.sp,
        fontWeight: FontWeight.w300,
        color: AppColors.appTextColor,
      ),
    );
  }
}
