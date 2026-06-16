import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/app_colors.dart';
import 'core/app_styles.dart';
import 'core/resources/app_navigation.dart';
import 'core/resources/routs_manager.dart';

void main() {
  runApp(const AnimoApp());
}

class AnimoApp extends StatelessWidget {
  const AnimoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          navigatorKey: AppNavigation.navigatorKey,
          title: 'Animooo',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.white,
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
            fontFamily: AppFonts.body,
          ),
          onGenerateRoute: RoutsManager.onGenerateRoute,
        );
      },
    );
  }
}
