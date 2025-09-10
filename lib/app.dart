import 'package:cattle_app/app/modules/onboarding_screen/bindings/onboarding_binding.dart';
import 'package:cattle_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.ONBOARDING,
      getPages: AppPages.routes,
      initialBinding: OnboardingBinding(),
    );
  }
}
