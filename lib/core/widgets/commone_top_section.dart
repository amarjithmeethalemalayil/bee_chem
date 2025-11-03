import 'package:bee_chem/core/asset_helper/asset_helper.dart';
import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonTopSection extends StatelessWidget {
  final String topText;
  const CommonTopSection({super.key, required this.topText});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 180.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AssetHelper.homeFrame),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 50.h,
          left: 20.w,
          right: 20.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _circleIcon(Icons.grid_view_rounded),
              _circleIcon(Icons.person),
            ],
          ),
        ),
        Positioned(
          bottom: 30.h,
          left: 0,
          right: 0,
          child: Center(
            child: Text(topText, style: Theme.of(context).textTheme.titleLarge),
          ),
        ),
      ],
    );
  }

  Widget _circleIcon(IconData icon) {
    return Container(
      height: 40.h,
      width: 40.h,
      decoration: const BoxDecoration(
        color: AppColors.scaffoldBg,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.appTextColor),
    );
  }
}
