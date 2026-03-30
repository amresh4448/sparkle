import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final isLoggedIn = FirebaseService.to.isLoggedIn;
    if (!isLoggedIn && route != Routes.login) {
      return const RouteSettings(name: Routes.login);
    }

    if (isLoggedIn && route == Routes.login) {
      return const RouteSettings(name: Routes.dashboard);
    }

    return null;
  }
}