import 'package:cattle_app/app/modules/cattle_analytics/bindings/cattle_analytics_binding.dart';
import 'package:cattle_app/app/modules/cattle_analytics/views/cattle_analytic_view.dart';
import 'package:cattle_app/app/modules/dashboard/bindings/dashboard_binding.dart';
import 'package:cattle_app/app/modules/dashboard/views/dashboard_view.dart';
import 'package:cattle_app/app/modules/login_screen/bindings/login_binding.dart';
import 'package:cattle_app/app/modules/login_screen/views/login_view.dart';
import 'package:cattle_app/app/modules/pashu-ai/bindings/pashu_binding.dart';
import 'package:cattle_app/app/modules/pashu-ai/views/pashu_view.dart';
import 'package:cattle_app/app/modules/navigation_bar/bindings/navigation_bar_binding.dart';
import 'package:cattle_app/app/modules/navigation_bar/views/navigation_bar_view.dart';
import 'package:cattle_app/app/modules/onboarding_screen/bindings/onboarding_binding.dart';
import 'package:cattle_app/app/modules/onboarding_screen/views/onboarding_views.dart';
import 'package:cattle_app/app/modules/profile/bindings/profile_binding.dart';
import 'package:cattle_app/app/modules/profile/views/profile_view.dart';
import 'package:cattle_app/app/modules/register_screen/bindings/register_binding.dart';
import 'package:cattle_app/app/modules/register_screen/views/register_view.dart';
import 'package:get/get.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static var INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegistrationView(),
      binding: RegistrationBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: _Paths.NAVIGATORBAR,
      page: () => const NavigationBarView(),
      binding: NavigationBarBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.PASHU,
      page: () => const PashuView(),
      binding: PashuBinding(),
    ),
    GetPage(
      name: _Paths.CATTLEANALYTICS,
      page: () => const CattleAnalyticsView(),
      binding: CattleAnalyticsBinding(),
    ),
  ];
}
