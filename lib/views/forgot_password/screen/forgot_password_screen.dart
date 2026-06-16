import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';
import '../../../core/validators.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/app_toast.dart';
import '../../otp_verification/screen/otp_verification_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void sendCode() {
    if (!formKey.currentState!.validate()) {
      AppToast.show(context, 'Please enter a valid email address', backgroundColor: Colors.red);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const OtpVerificationScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8.h),
                const AppBackButton(label: 'Back'),
                SizedBox(height: 40.h),
                Text('Forgot Your Password ?', style: AppStyles.pageTitle),
                SizedBox(height: 12.h),
                Text(
                  'Please enter the email address associated with your account, and we\'ll send you OTP to reset your password.',
                  style: AppStyles.description,
                ),
                SizedBox(height: 32.h),
                AppTextField(
                  label: 'Email',
                  hint: 'Enter your email address',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.checkEmail,
                ),
                SizedBox(height: 40.h),
                AppButton(
                  text: 'Send Code',
                  onPressed: sendCode,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
