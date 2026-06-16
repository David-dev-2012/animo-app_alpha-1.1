import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_toast.dart';
import '../../create_new_password/screen/create_new_password_screen.dart';
import '../widgets/otp_input.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  String otpCode = '';

  int _secondsRemaining = 59;
  Timer? _timer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _canResend = false;
    _secondsRemaining = 59;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        setState(() => _canResend = true);
        timer.cancel();
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  void _resendCode() {
    if (!_canResend) return;
    _startTimer();
  }

  void _confirm() {
    if (otpCode.length < 4) {
      AppToast.show(context, 'Please enter the full 4-digit code', backgroundColor: Colors.red);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const CreateNewPasswordScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),
              const AppBackButton(label: 'Cancel'),
              SizedBox(height: 40.h),
              Text('OTP Verification', style: AppStyles.pageTitle),
              SizedBox(height: 12.h),
              Text(
                'Please enter the 4 digit code sent to your email',
                style: AppStyles.description,
              ),
              SizedBox(height: 40.h),
              OtpInput(
                onChanged: (code) => setState(() => otpCode = code),
                onCompleted: (code) => setState(() => otpCode = code),
              ),
              SizedBox(height: 40.h),
              AppButton(
                text: 'Confirm',
                onPressed: _confirm,
              ),
              SizedBox(height: 24.h),
              Center(
                child: _canResend
                    ? GestureDetector(
                        onTap: _resendCode,
                        child: Text('Resend Code', style: TextStyle(
                          fontFamily: AppFonts.body,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        )),
                      )
                    : Text(
                        'Resend Code In $minutes:$seconds',
                        style: TextStyle(
                          fontFamily: AppFonts.body,
                          fontSize: 14.sp,
                          color: AppColors.hint,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
