import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_styles.dart';
import '../../../core/validators.dart';

class PasswordRules extends StatelessWidget {
  final String password;

  const PasswordRules({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final rules = [
      _Rule('Minimum 8 characters.', password.length >= 8),
      _Rule('One uppercase character.', Validators.hasUppercase(password)),
      _Rule('One lowercase character.', Validators.hasLowercase(password)),
      _Rule('One special character.', Validators.hasSpecial(password)),
      _Rule('One number.', Validators.hasNumber(password)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final rule in rules)
          Padding(
            padding: EdgeInsets.only(bottom: 6.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.circle,
                  size: 7.sp,
                  color: rule.done ? Colors.green : Colors.red,
                ),
                SizedBox(width: 8.w),
                Text(
                  rule.text,
                  style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: rule.done ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Rule {
  final String text;
  final bool done;
  _Rule(this.text, this.done);
}
