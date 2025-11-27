import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/view/auth/loginScreen/loginScreenView.dart';
import 'package:i_cloud_manager/app/view/splash_screen_view/splashScreenView.dart';
import 'package:i_cloud_manager/app/view/subscription_screen_view/subscription_screen_view.dart';

import '../../view/auth/otpScreen/otp_screen_view.dart';
import '../../view/backup_setting_screen_view/backupSettingsScreenView.dart';
import '../../view/home_screen_view/home_screen_view.dart';
import 'route_name.dart';

class AppRoutes {
  static List<GetPage> appRoutes() {
    return [
      GetPage(
        name: RouteName.splashScreen,
        page: () => SplashScreenView(),
        transition: Transition.leftToRight,
        curve: Curves.easeInOut,
        transitionDuration: const Duration(seconds: 1),
      ),
      GetPage(
        name: RouteName.homeScreenView,
        page: () => HomeScreenView(),
        transition: Transition.leftToRightWithFade,
        curve: Curves.easeInOut,
        transitionDuration: const Duration(seconds: 1),
      ),
      GetPage(
        name: RouteName.backUpSettingScreenView,
        page: () => BackUpSettingScreenView(),
        transition: Transition.fade,
        curve: Curves.easeInOut,
        transitionDuration: const Duration(seconds: 1),
      ),
      GetPage(
        name: RouteName.subscriptionScreenView,
        page: () => SubscriptionScreenView(),
        transition: Transition.fade,
        curve: Curves.easeInOut,
        transitionDuration: const Duration(seconds: 1),
      ),
      GetPage(
        name: RouteName.otpScreenView,
        page: () => OtpScreenView(),
        transition: Transition.fade,
        curve: Curves.easeInOut,
        transitionDuration: const Duration(seconds: 1),
      ),
      GetPage(
        name: RouteName.loginScreenView,
        page: () => LoginScreenView(),
        transition: Transition.fade,
        curve: Curves.easeInOut,
        transitionDuration: const Duration(seconds: 2),
      ),
    ];
  }
}
