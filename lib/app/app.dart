import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/routes/app_pages.dart';
import 'package:sparkle/routes/app_routes.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      defaultTransition: Transition.fade,
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.login,
      fallbackLocale: const Locale('en', 'US'),
      getPages: AppPages.routes,
      locale: Get.deviceLocale,
    );
  }
}