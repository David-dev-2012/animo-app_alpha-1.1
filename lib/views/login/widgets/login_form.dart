import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/validators.dart';
import '../../widgets/app_text_field.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final VoidCallback onTogglePassword;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.obscurePassword,
    required this.onTogglePassword,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          label: 'Email',
          hint: 'Enter your email address',
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          validator: Validators.checkEmail,
        ),
        SizedBox(height: 20.h),
        AppTextField(
          label: 'Password',
          hint: '********',
          controller: passwordController,
          isPassword: true,
          obscure: obscurePassword,
          onToggleObscure: onTogglePassword,
          validator: Validators.checkPassword,
        ),
      ],
    );
  }
}
