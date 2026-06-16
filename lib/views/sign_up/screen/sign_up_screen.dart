import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../controllers/user_controller.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';
import '../../../models/user_model.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_toast.dart';
import '../../widgets/logo_header.dart';
import '../widgets/sign_up_footer.dart';
import '../widgets/sign_up_form.dart';
import '../widgets/upload_image_box.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirm = true;

  String password = '';

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void signUp() {
    if (!formKey.currentState!.validate()) return;

    final user = UserModel(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: passwordController.text,
    );

    final error = UserController.addUser(user);

    AppToast.show(
      context,
      error ?? 'Account created successfully',
      backgroundColor: error == null ? AppColors.primary : Colors.red,
    );

    if (error == null) {
      Navigator.of(context).pop();
    }
  }

  void selectFile() {
    AppToast.show(context, 'File picker coming soon');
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
                SizedBox(height: 12.h),
                Align(alignment:Alignment.center ,child: const LogoHeader()),
                SizedBox(height: 12.h),
                Center(
                  child: Text('Sign Up', style: AppStyles.screenTitle),
                ),
                SizedBox(height: 24.h),
                SignUpForm(
                  firstNameController: firstNameController,
                  lastNameController: lastNameController,
                  emailController: emailController,
                  phoneController: phoneController,
                  passwordController: passwordController,
                  confirmController: confirmController,
                  obscurePassword: obscurePassword,
                  obscureConfirm: obscureConfirm,
                  onTogglePassword: () => setState(
                    () => obscurePassword = !obscurePassword,
                  ),
                  onToggleConfirm: () => setState(
                    () => obscureConfirm = !obscureConfirm,
                  ),
                  password: password,
                  onPasswordChanged: (value) =>
                      setState(() => password = value),
                ),
                SizedBox(height: 20.h),
                UploadImageBox(onTap: selectFile),
                SizedBox(height: 24.h),
                AppButton(text: 'Sign Up', onPressed: signUp),
                SizedBox(height: 20.h),
                SignUpFooter(
                  onLoginTap: () => Navigator.of(context).pop(),
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
