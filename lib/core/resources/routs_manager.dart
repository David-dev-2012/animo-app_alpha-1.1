import 'package:flutter/material.dart';
import '../../views/forgot_password/screen/forgot_password_screen.dart';
import '../../views/login/screen/login_screen.dart';
import '../../views/otp_verification/screen/otp_verification_screen.dart';
import '../../views/sign_up/screen/sign_up_screen.dart';
import '../../views/create_new_password/screen/create_new_password_screen.dart';
import '../unknown_rout_page.dart';

class RoutsManager {
  RoutsManager._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Widget page;

    if (settings.name == RoutesNameManager.login.routeName) {
      page = LoginScreen();
    } else if (settings.name == RoutesNameManager.signUp.routeName) {
      page = SignUpScreen();
    } else if (settings.name == RoutesNameManager.forgotPassword.routeName) {
      page = ForgotPasswordScreen();
    } else if (settings.name == RoutesNameManager.otpVerification.routeName) {
      page = OtpVerificationScreen();
    } else if (settings.name == RoutesNameManager.createNewPassword.routeName) {
      page = CreateNewPasswordScreen();
    } else {
      page = UnknownRoutPage();
    }

    return _slideRoute(page, settings);
  }

  static PageRoute _slideRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          )),
          child: child,
        );
      },
    );
  }
}

enum RoutesNameManager {
  login("/"),
  signUp("/singUp"),
  forgotPassword("/forgotPassword"),
  otpVerification("/otpVerification"),
  createNewPassword("/createNewPassword");

  final String routeName;

  const RoutesNameManager(this.routeName);
}
