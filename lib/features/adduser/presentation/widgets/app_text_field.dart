import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final IconData? prefix;
  final Widget? suffix;
  final TextInputType? type;
  final String? Function(String?)? validator;
  final Function()? onTap;
  const AppTextField({
    super.key,
    required this.hint,
    this.prefix,
    this.suffix,
    required this.controller,
    this.type,
    this.validator,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          prefixIcon: prefix != null
              ? Icon(prefix, color: AppColors.specialTextColor)
              : null,
          suffixIcon: suffix != null
              ? InkWell(onTap: onTap ?? () {}, child: suffix)
              : null,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 14,
          ),
        ),
        keyboardType: type,
        validator: validator,
      ),
    );
  }
}
