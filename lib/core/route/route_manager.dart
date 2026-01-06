import 'package:flutter/material.dart';
import 'package:new_app/presentation/auth/login/view/login_screen.dart';
import '../../presentation/Privacypolicy/view/Privacy_policy.dart';
import '../../presentation/add_Task/view/add_task.dart';
import '../../presentation/auth/new_password/view/new_password.dart';
import '../../presentation/auth/signup/view/signup_screen.dart';
import '../../presentation/auth/verify_email/view/verify_email.dart';
import '../../presentation/auth/verify_otp/view/verify_otp.dart';
import '../../presentation/changePassword/view/change_password.dart';
import '../../presentation/condition/view/condition.dart';
import '../../presentation/editProfile/view/edit_profile.dart';
import '../../presentation/edit_task/view/edit_task.dart';
import '../../presentation/home/view/home.dart';
import '../../presentation/my_profile/view/my_profile.dart';
import '../../presentation/onboarding/view/onboarding_screen.dart';
import '../../presentation/profile/view/profile.dart';
import '../../presentation/setting/view/setting.dart';
import '../../presentation/splash/view/splash_screen.dart';

class RouteNames {
  static const String splashScreen = '/';
  static const String onboardingScreen = '/onboarding';
  static const String loginScreen = '/login';
  static const String signupScreen = '/SignupScreen';
  static const String verifyEmail = '/VerifyEmail';
  static const String verifyOtp = '/VerifyOtp';
  static const String newPassword = '/NewPassword';
  static const String home = '/Home';
  static const String addTask = '/AddTask';
  static const String editTask = '/EditTask';
  static const String profile = '/Profile';
  static const String myProfile = '/MyProfile';
  static const String setting = '/Setting';
  static const String changePassword = '/ChangePassword';
  static const String editProfile = '/EditProfile';
  static const String condition = '/Condition';
  static const String privacyPolicy = '/PrivacyPolicy';
}

class AppRoutes {
  static const String initialRoute = RouteNames.splashScreen;

  static final Map<String, WidgetBuilder> routes = {
    RouteNames.splashScreen: (context) => const SplashScreen(),
    RouteNames.onboardingScreen: (context) => const OnboardingScreen(),
    RouteNames.loginScreen: (context) => const LoginScreen(),
    RouteNames.signupScreen: (context) => const SignupScreen(),
    RouteNames.verifyEmail: (context) => const VerifyEmail(),
    RouteNames.verifyOtp: (context) => const VerifyOtp(),
    RouteNames.newPassword: (context) => const NewPassword(),
    RouteNames.home: (context) => const Home(),
    RouteNames.addTask: (context) => const AddTask(),
    RouteNames.editTask: (context) => const EditTask(),
    RouteNames.profile: (context) => const Profile(),
    RouteNames.myProfile: (context) => const MyProfile(),
    RouteNames.setting: (context) => const Setting(),
    RouteNames.changePassword: (context) => const ChangePassword(),
    RouteNames.editProfile: (context) => const EditProfile(),
    RouteNames.condition: (context) => const Condition(),
    RouteNames.privacyPolicy: (context) => const PrivacyPolicy(),
  };
}
