import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/app_colors.dart';
import '../../core/app_styles.dart';

class AppBackButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const AppBackButton({super.key, this.label = 'Back', this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.of(context).pop(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.arrow_back_ios, size: 18.sp, color: AppColors.primary),
          SizedBox(width: 4.w),
          Text(label, style: TextStyle(
            fontFamily: AppFonts.body,
            fontSize: 14.sp,
            color: AppColors.primary,
            fontWeight: FontWeight.w500,
          )),
        ],
      ),
    );
  }
}
