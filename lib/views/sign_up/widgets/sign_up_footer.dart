import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_styles.dart';

class SignUpFooter extends StatelessWidget {
  final VoidCallback onLoginTap;

  const SignUpFooter({super.key, required this.onLoginTap});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Have an account already? ', style: AppStyles.footerText),
          GestureDetector(
            onTap: onLoginTap,
            child: Text(
              'Log in',
              style: AppStyles.link.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
