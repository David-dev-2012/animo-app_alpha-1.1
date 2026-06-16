import 'package:flutter/material.dart';
import '../../../core/app_styles.dart';

class ForgetPasswordText extends StatelessWidget {
  final VoidCallback? onTap;

  const ForgetPasswordText({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: onTap,
        child: Text('Forget Password....?', style: AppStyles.link),
      ),
    );
  }
}
