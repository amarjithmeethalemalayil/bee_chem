import 'package:flutter/material.dart';
import 'package:bee_chem/core/theme/app_colors.dart'; // Make sure to import your AppColors

class MyCheckBox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const MyCheckBox({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: value,
      onChanged: onChanged,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      side: WidgetStateBorderSide.resolveWith(
        (states) => BorderSide(
          color: states.contains(WidgetState.selected)
              ? AppColors.primaryColor
              : AppColors.primaryColor.withOpacity(0.5),
          width: 2,
        ),
      ),
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return Colors.transparent;
      }),
      checkColor: AppColors.scaffoldBg,
      splashRadius: 20,
    );
  }
}
