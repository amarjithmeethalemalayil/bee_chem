import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SmallButton extends StatelessWidget {
  final bool ifSave;
  final VoidCallback onPressed;
  final String? btnText;
  const SmallButton({
    super.key,
    this.ifSave = false,
    required this.onPressed,
    this.btnText,
  });

  @override
  Widget build(BuildContext context) {
    return ifSave
        ? Expanded(
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
              child: Text(
                btnText ?? 'SAVE',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          )
        : Expanded(
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.specialTextColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
              child: Text(
                'CANCEL',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          );
  }
}
