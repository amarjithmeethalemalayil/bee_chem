import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:bee_chem/core/theme/app_text_theme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.scaffoldBg,
      textTheme: AppTextTheme.textTheme,
    );
  }
}
