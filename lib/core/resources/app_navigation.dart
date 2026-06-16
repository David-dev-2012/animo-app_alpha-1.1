import 'package:flutter/material.dart';
import 'routs_manager.dart';

class AppNavigation {
  AppNavigation._();

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static BuildContext? get context => navigatorKey.currentContext;

  static Future<dynamic> pushNamed(RoutesNameManager route) =>
      navigatorKey.currentState?.pushNamed(route.routeName) ?? Future.value(null);

  static void pop() => navigatorKey.currentState?.pop();

  static void pushNamedAndRemoveUntil(RoutesNameManager route) =>
      navigatorKey.currentState?.pushNamedAndRemoveUntil(
        route.routeName,
        (route) => true,
      );
}
