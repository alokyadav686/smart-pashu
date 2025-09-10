part of 'app_pages.dart';


abstract class Routes {
  Routes._();
  static const LOGIN = _Paths.LOGIN;
  static const ONBOARDING = _Paths.ONBOARDING;
  static const REGISTER = _Paths.REGISTER;
  static const NAVIGATORBAR = _Paths.NAVIGATORBAR;
  static const DASHBOARD = _Paths.DASHBOARD;
  static const PROFILE = _Paths.PROFILE;
  static const PASHU = _Paths.PASHU;
  static const CATTLEANALYTICS = _Paths.CATTLEANALYTICS;




}

abstract class _Paths {
  _Paths._();

  static const LOGIN = '/login';
  static const ONBOARDING = '/onboarding';
  static const REGISTER = '/register';
  static const NAVIGATORBAR = '/navigator_bar';
  static const DASHBOARD = '/dashboard';
  static const PROFILE = '/profile';
  static const PASHU = '/Pashu';
  static const CATTLEANALYTICS = '/cattle_analytics';

}