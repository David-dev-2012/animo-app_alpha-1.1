import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

class AppFonts {
  AppFonts._();
  static const String title = 'OtamaEp';
  static const String body = 'Poppins';
}

class AppStyles {
  AppStyles._();

  static TextStyle get screenTitle => TextStyle(
    fontFamily: AppFonts.title,
    fontSize: 38.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
  );

  static TextStyle get fieldLabel => TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.label,
  );

  static TextStyle get hint => TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 14.sp,
    color: AppColors.hint,
  );

  static TextStyle get input => TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 15.sp,
    color: AppColors.textDark,
  );

  static TextStyle get link => TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.primary,
  );

  static TextStyle get button => TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle get footerText => TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 14.sp,
    color: AppColors.textDark,
  );

  static TextStyle get pageTitle => TextStyle(
    fontFamily: AppFonts.title,
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle get description => TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 14.sp,
    color: AppColors.hint,
    height: 1.5,
  );
}
