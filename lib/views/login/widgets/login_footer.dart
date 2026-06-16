import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_styles.dart';

class LoginFooter extends StatelessWidget {
  final VoidCallback onSignUpTap;

  const LoginFooter({super.key, required this.onSignUpTap});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Don't have an account? ", style: AppStyles.footerText),
          GestureDetector(
            onTap: onSignUpTap,
            child: Text(
              'Sign up now',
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
