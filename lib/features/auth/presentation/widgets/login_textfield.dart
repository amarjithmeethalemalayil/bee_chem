import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmailTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final bool? obscureText;
  final IconData? prefixIcon;

  const EmailTextField({
    super.key,
    this.controller,
    this.hintText,
    this.obscureText = false,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.scaffoldBg,
              borderRadius: BorderRadius.circular(50.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.appTextColor.withOpacity(0.2),
                  blurRadius: 10.r,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: TextField(
              controller: controller,
              obscureText: obscureText ?? false,
              decoration: InputDecoration(
                hintText: hintText ?? "Text",
                hintStyle: Theme.of(context).textTheme.bodyMedium,
                border: InputBorder.none,
                contentPadding: EdgeInsets.only(
                  left: 80.w,
                  right: 24.w,
                  top: 10.h,
                ),
                suffixIcon: (obscureText ?? false)
                    ? Icon(
                        Icons.visibility_outlined,
                        color: AppColors.appTextColor,
                      )
                    : SizedBox(),
              ),
            ),
          ),
          Positioned(
            left: 2.w,
            top: (45.h - 60.w) / 2,
            child: Container(
              width: 60.w,
              height: 60.w,
              decoration: BoxDecoration(
                color: AppColors.scaffoldBg,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.appTextColor.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: Icon(
                prefixIcon,
                color: AppColors.appTextColor,
                size: 28.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
