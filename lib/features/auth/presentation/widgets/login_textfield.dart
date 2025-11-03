import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginTextfield extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final bool obscureText;
  final IconData? prefixIcon;
  final String? Function(String?)? validator;
  final IconButton? suffixIcon;

  const LoginTextfield({
    super.key,
    this.controller,
    this.hintText,
    this.obscureText = false,
    this.prefixIcon,
    this.validator,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Card(
            elevation: 5,
            child: TextFormField(
              controller: controller,
              obscureText: obscureText,
              validator: validator,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.scaffoldBg,
                hintText: hintText ?? "Text",
                hintStyle: Theme.of(context).textTheme.bodyMedium,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50.r),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.only(
                  left: 80.w,
                  right: 24.w,
                  top: 10.h,
                ),
                suffixIcon: suffixIcon,
              ),
            ),
          ),
          Positioned(
            left: -2.w,
            top: (55.h - 60.w) / 2,
            child: Container(
              width: 60.w,
              height: 60.w,
              decoration: BoxDecoration(
                color: AppColors.scaffoldBg,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.appTextColor.withValues(alpha: 0.2),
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
