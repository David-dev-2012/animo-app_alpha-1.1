import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_styles.dart';
import '../../../core/validators.dart';

class PasswordRequirements extends StatelessWidget {
  final String password;

  const PasswordRequirements({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final rules = [
      _Rule('Minimum characters 12.', Validators.hasMinLength(password)),
      _Rule('One uppercase character.', Validators.hasUppercase(password)),
      _Rule('One lowercase character.', Validators.hasLowercase(password)),
      _Rule('One special character.', Validators.hasSpecial(password)),
      _Rule('One number.', Validators.hasNumber(password)),
    ];

    final allDone = rules.every((rule) => rule.done);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 8.h),
        if (!allDone)
          Padding(
            padding: EdgeInsets.only(bottom: 6.h),
            child: Text(
              'Please add all necessary characters to create safe password.',
              style: TextStyle(
                fontFamily: AppFonts.body,
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: Colors.red,
              ),
            ),
          ),
        for (final rule in rules)
          Padding(
            padding: EdgeInsets.only(bottom: 3.h),
            child: Row(
              children: [
                Icon(
                  Icons.circle,
                  size: 6.sp,
                  color: rule.done ? Colors.green : Colors.red,
                ),
                SizedBox(width: 6.w),
                Text(
                  rule.text,
                  style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 11.5.sp,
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
