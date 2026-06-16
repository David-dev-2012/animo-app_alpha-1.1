import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/validators.dart';
import '../../widgets/app_text_field.dart';
import 'password_requirements.dart';

class SignUpForm extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController confirmController;
  final bool obscurePassword;
  final bool obscureConfirm;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirm;
  final String password;
  final void Function(String) onPasswordChanged;

  const SignUpForm({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.confirmController,
    required this.obscurePassword,
    required this.obscureConfirm,
    required this.onTogglePassword,
    required this.onToggleConfirm,
    required this.password,
    required this.onPasswordChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          label: 'First Name',
          hint: 'Enter your First Name',
          controller: firstNameController,
          validator: (v) => Validators.checkName(v, 'First Name'),
        ),
        SizedBox(height: 16.h),
        AppTextField(
          label: 'Last Name',
          hint: 'Enter your Last Name',
          controller: lastNameController,
          validator: (v) => Validators.checkName(v, 'Last Name'),
        ),
        SizedBox(height: 16.h),
        AppTextField(
          label: 'Email',
          hint: 'Enter your email address',
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          validator: Validators.checkEmail,
        ),
        SizedBox(height: 16.h),
        AppTextField(
          label: 'Phone',
          hint: 'Enter your Phone',
          controller: phoneController,
          keyboardType: TextInputType.phone,
          validator: Validators.checkPhone,
        ),
        SizedBox(height: 16.h),
        AppTextField(
          label: 'Password',
          hint: '********',
          controller: passwordController,
          isPassword: true,
          obscure: obscurePassword,
          onToggleObscure: onTogglePassword,
          validator: Validators.checkStrongPassword,
          onChanged: onPasswordChanged,
        ),
        PasswordRequirements(password: password),
        SizedBox(height: 16.h),
        AppTextField(
          label: 'Confirm Password',
          hint: '********',
          controller: confirmController,
          isPassword: true,
          obscure: obscureConfirm,
          onToggleObscure: onToggleConfirm,
          validator: (v) =>
              Validators.checkConfirmPassword(v, passwordController.text),
        ),
      ],
    );
  }
}
