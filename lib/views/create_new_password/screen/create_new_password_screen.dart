import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';
import '../../../core/validators.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/app_toast.dart';
import '../widgets/password_rules.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  State<CreateNewPasswordScreen> createState() => _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscureNew = true;
  bool obscureConfirm = true;
  String password = '';

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void submit() {
    if (!formKey.currentState!.validate()) {
      AppToast.show(context, 'Please check your inputs', backgroundColor: Colors.red);
      return;
    }

    AppToast.show(context, 'Password reset successfully');
    Navigator.of(context).popUntil((route) => route.isFirst);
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
                const AppBackButton(label: 'Cancel'),
                SizedBox(height: 40.h),
                Text('Create New Password', style: AppStyles.pageTitle),
                SizedBox(height: 32.h),
                AppTextField(
                  label: 'New Password',
                  hint: '********',
                  controller: newPasswordController,
                  isPassword: true,
                  obscure: obscureNew,
                  onToggleObscure: () => setState(() => obscureNew = !obscureNew),
                  validator: Validators.checkStrongPassword,
                  onChanged: (value) => setState(() => password = value),
                ),
                SizedBox(height: 12.h),
                PasswordRules(password: password),
                SizedBox(height: 20.h),
                AppTextField(
                  label: 'Confirm Password',
                  hint: '********',
                  controller: confirmPasswordController,
                  isPassword: true,
                  obscure: obscureConfirm,
                  onToggleObscure: () => setState(() => obscureConfirm = !obscureConfirm),
                  validator: (v) => Validators.checkConfirmPassword(v, newPasswordController.text),
                  onChanged: (_) => setState(() {}),
                ),
                SizedBox(height: 40.h),
                AppButton(
                  text: 'Submit',
                  onPressed: submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
