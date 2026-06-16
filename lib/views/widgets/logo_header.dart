import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/app_colors.dart';

class LogoHeader extends StatelessWidget {
  const LogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(
          'assets/images/svg/animo.svg',
          width: 90.w,
          height: 110.h,
          fit: BoxFit.contain,
        ),
        SizedBox(height: 8.h),
        Text(
          'Animo',
          style: TextStyle(
            fontFamily: 'OriginalSurfer',
            fontSize: 24.sp,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
