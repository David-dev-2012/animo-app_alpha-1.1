import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../controllers/user_controller.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';
import '../../forgot_password/screen/forgot_password_screen.dart';
import '../../sign_up/screen/sign_up_screen.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_toast.dart';
import '../../widgets/logo_header.dart';
import '../widgets/forget_password_text.dart';
import '../widgets/login_footer.dart';
import '../widgets/login_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    if (!formKey.currentState!.validate()) return;

    final user = UserController.getUser(
      emailController.text.trim(),
      passwordController.text,
    );

    final message =
        user == null ? 'Wrong email or password' : 'Welcome ${user.firstName}!';

    AppToast.show(
      context,
      message,
      backgroundColor: user == null ? Colors.red : AppColors.primary,
    );
  }

  void goToForgotPassword() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
    );
  }

  void goToSignUp() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SignUpScreen()),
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
              children: [
                SizedBox(height: 16.h),
                const LogoHeader(),
                SizedBox(height: 20.h),
                Text('Log In', style: AppStyles.screenTitle),
                SizedBox(height: 32.h),
                LoginForm(
                  emailController: emailController,
                  passwordController: passwordController,
                  obscurePassword: obscurePassword,
                  onTogglePassword: () => setState(
                    () => obscurePassword = !obscurePassword,
                  ),
                ),
                SizedBox(height: 8.h),
                ForgetPasswordText(onTap: goToForgotPassword),
                SizedBox(height: 32.h),
                AppButton(text: 'Log In', onPressed: login),
                SizedBox(height: 180.h),
                LoginFooter(onSignUpTap: goToSignUp),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
